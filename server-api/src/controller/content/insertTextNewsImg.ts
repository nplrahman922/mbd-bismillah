import { Context } from "hono";
import path from 'node:path';
import { sendResponse } from "@/logs/logs-system";
import { adminsql } from "@/db/connection";


export const updateAddProfileImgController = async (c : Context) => {
    const procces = 'INSERT TEXT NEWS WITH IMAGE'

    try {
        const authHeader = c.req.header("Authorization");
        
        if (!authHeader || !authHeader.startsWith("Bearer ")) {
            return sendResponse(c, 401, 'error', procces, 'Refresh token gagal!', 'Refresh token gagal!', null, 'REFRESH_TOKEN_ERROR');
        }

        const token = authHeader.split(" ")[1];

        const body = await c.req.parseBody()
        const article_img = body.article_img;
        const title = body.title;
        const img = body.img_url;

        if (!article_img || typeof article_img === 'string') {
            return sendResponse(c, 400, 'error', procces, 'Request body tidak valid', 'Request body tidak valid', null, 'REQUEST_INVALID')
        }

        const article_img_file =  ['image/png', 'image/jpg', 'image/jpeg'];

        if (!article_img_file.includes(article_img.type)) {
            return sendResponse(c, 400, 'error', procces, 'File tidak didukung!', 'File tidak didukung!', null, 'REQUEST_INVALID')
        }

        const max_size = 1024 * 1024 * 2;
        
        if (article_img.size > max_size) {
            return sendResponse(c, 400, 'error', procces, 'File terlalu besar!', 'File terlalu besar!', null, 'REQUEST_INVALID');
        }

        const insert_img_url = await adminsql.begin(async (sql) => {
            await sql`SELECT set_config('app.current_token', ${token}::TEXT, true)`;
            return await sql`CALL insert_new_article(${title}::VARCHAR, ${v_summary}::TEXT, ${v_content}::JSON, ${tag}::TEXT[], ${category}::TEXT[], NULL , NULL , NULL)`;
        });

    } catch (error : any) {
        console.error("Error di update-user:", error);
        return sendResponse(c, 500, procces, 'error', procces, 'Internal Server Error', 'Internal Server Error', null, 'INTERNAL_SERVER_ERROR')
    }
}