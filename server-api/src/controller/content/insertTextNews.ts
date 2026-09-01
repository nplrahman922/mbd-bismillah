import { Context } from "hono";
import { insert_article_payload } from "@/controller/type";
import { adminsql } from "@/db/connection";
import { sendResponse } from "@/logs/logs-system";

export const insertTextNews = async (c: Context) => {
    const process = "INSERT ARTICLE";
    try {
        const authHeader = c.req.header("Authorization");

        if (!authHeader || !authHeader.startsWith("Bearer ")) {
            return sendResponse(c, 401, 'error', process, 'Token tidak ditemukan!', 'Token tidak ditemukan!', null, 'TOKEN_NOT_FOUND');
        }

        const token = authHeader.split(" ")[1];

        let payload: insert_article_payload;
        try {
            payload = await c.req.json() as insert_article_payload;
        } catch {
            return sendResponse(c, 400, 'error', process, 'Format JSON body tidak valid!', 'Format JSON body tidak valid!', null, 'INVALID_JSON_BODY');
        }

        const { title, summary, content, tag, category } = payload;

        if (!title || typeof title !== "string" || title.trim().length === 0) {
            return sendResponse(c, 400, 'error', process, 'Title tidak boleh kosong!', 'Title tidak boleh kosong!', null, 'INVALID_INPUT');
        }

        if (content === undefined || content === null || content === "") {
            return sendResponse(c, 400, 'error', process, 'Content tidak boleh kosong!', 'Content tidak boleh kosong!', null, 'INVALID_INPUT');
        }

        const v_content = typeof content === "string" ? content : JSON.stringify(content);
        const v_summary = summary ?? null;

        const insert_article = await adminsql.begin(async (sql) => {
            await sql`SELECT set_config('app.current_token', ${token}::TEXT, true)`;
            return await sql`CALL insert_new_article(${title}::VARCHAR, ${v_summary}::TEXT, ${v_content}::JSON, ${tag}::TEXT[], ${category}::TEXT[], NULL , NULL , NULL)`;
        });

        const data = insert_article[0]

        const res_payload = {
            message : data.v_message,
            title : data.v_title,
            article_id : data.v_article_id
        }

        return sendResponse(c, 200, 'success', process, 'Insert article berhasil!', 'Insert article berhasil!', res_payload, 'INSERT_ARTICLE_SUCCESS');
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

            return sendResponse(c, statuscode, 'error', process, 'Insert article gagal!', 'Insert article gagal!', res_error_message, 'INSERT_ARTICLE_ERROR');
        }
        return sendResponse(c, 500, 'error', process, 'Insert article gagal!', 'Insert article gagal!', null, 'INSERT_ARTICLE_ERROR');
    }
}