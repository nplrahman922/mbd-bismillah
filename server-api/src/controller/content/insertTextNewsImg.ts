import { Context } from "hono";
import path from 'node:path';
import { mkdir } from 'node:fs/promises';
import { sendResponse } from "@/logs/logs-system";
import { adminsql } from "@/db/connection";

const foto_type: Record<string, string> = {
    'image/png': 'png',
    'image/jpg': 'jpg',
    'image/jpeg': 'jpg',
};
const savepath = path.join(process.cwd(), 'src', 'img', 'article');

export const insertArticleImg = async (c: Context) => {
    const process = "INSERT ARTICLE IMAGE";

    try {
        const authHeader = c.req.header("Authorization");

        if (!authHeader || !authHeader.startsWith("Bearer ")) {
            return sendResponse(c, 401, 'error', process, 'Token tidak ditemukan!', 'Token tidak ditemukan!', null, 'TOKEN_NOT_FOUND');
        }

        const token = authHeader.split(" ")[1];

        const body = await c.req.parseBody();
        const article_img = body.article_img;
        const id_article = body.id_article;

        if (!article_img || typeof article_img === 'string') {
            return sendResponse(c, 400, 'error', process, 'File gambar tidak ditemukan!', 'File gambar tidak ditemukan!', null, 'INVALID_INPUT');
        }

        if (!id_article || typeof id_article !== 'string') {
            return sendResponse(c, 400, 'error', process, 'ID artikel tidak boleh kosong!', 'ID artikel tidak boleh kosong!', null, 'INVALID_INPUT');
        }

        const img_ext = foto_type[article_img.type];

        if (!img_ext) {
            return sendResponse(c, 400, 'error', process, 'File tidak didukung!', 'File tidak didukung!', null, 'INVALID_INPUT');
        }

        const max_size = 500 * 1024 ;

        if (article_img.size > max_size) {
            return sendResponse(c, 400, 'error', process, 'File terlalu besar!', 'File terlalu besar!', null, 'INVALID_INPUT');
        }

        const result = await adminsql.begin(async (sql) => {
            await sql`SELECT set_config('app.current_token', ${token}::TEXT, true)`;
            return await sql`CALL insert_photo_article(${id_article}::UUID, ${img_ext}::TEXT, NULL, NULL)`;
        });

        const new_img_name = result[0]?.v_new_img_url as string | undefined;

        if (!new_img_name) {
            return sendResponse(c, 500, 'error', process, 'Gagal mendapatkan nama file dari database!', 'Insert gambar artikel gagal!', null, 'INTERNAL_SERVER_ERROR');
        }

        try {
            const filePath = path.join(savepath, new_img_name);
            await Bun.write(filePath, article_img);
        } catch (writeError) {
            console.error("Gagal menyimpan file gambar:", writeError);
            const cancel = await adminsql.begin(async(sql) => {
                await sql`SELECT set_config('app.current_token', ${token}::TEXT, true)`;
                return await sql`CALL cancel_insert_img(${id_article}::UUID, ${new_img_name}::TEXT, NULL)`;
            });

            if (cancel[0].v_message !== 'Gambar berhasil direset ulang kembali') {
                return sendResponse(c, 500, 'error', process, 'Gagal mereset gambar!', 'Insert gambar artikel gagal!', null, 'INTERNAL_SERVER_ERROR');
            }

            const err_cancel_message = cancel[0].v_message as string;

            return sendResponse(c, 500, 'error', process, 'Gagal menyimpan file gambar!', 'Insert gambar artikel gagal!', { message: err_cancel_message }, 'INTERNAL_SERVER_ERROR');
        }

        return sendResponse(c, 200, 'success', process, 'Gambar berhasil ditambahkan!', 'Gambar berhasil ditambahkan!', { img_url: new_img_name }, 'INSERT_ARTICLE_IMAGE_SUCCESS');

    } catch (error: any) {
        if (error.name === 'PostgresError') {
            const o_message = error.message;
            const o_detail = error.detail;
            const o_hint = error.hint;
            const o_code = error.code;

            let statuscode = 500;
            if (o_code === "22P02") {
                statuscode = 400;
            }

            const res_error_message = {
                message: o_message,
                ...(o_detail && { detail: o_detail }),
                ...(o_hint && { hint: o_hint })
            };

            return sendResponse(c, statuscode, 'error', process, 'Insert gambar artikel gagal!', 'Insert gambar artikel gagal!', res_error_message, 'INSERT_ARTICLE_IMAGE_ERROR');
        }

        console.error("Error di insertArticleImageController:", error);
        return sendResponse(c, 500, 'error', process, 'Insert gambar artikel gagal!', 'Internal Server Error', null, 'INTERNAL_SERVER_ERROR');
    }
}