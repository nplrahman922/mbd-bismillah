import { Context } from "hono";
import { adminsql } from "@/db/connection";
import { sendResponse } from "@/logs/logs-system";
import { randomUUID } from "node:crypto";

export const getTextNews = async (c: Context) => {
    const procces = 'GET TEXT NEWS';

    try {
        const id_article = c.req.param('id_article');

        if (!id_article) {
            return sendResponse(c, 400, "error", procces, "ID Artikel tidak boleh kosong!", "ID Artikel tidak boleh kosong!", null, "INVALID_INPUT");
        }

        const cursorName = `cursor_${randomUUID().replace(/-/g, "_")}`;
        
        const result = await adminsql.begin(async(sql) => {
            await sql`CALL get_content_news(${id_article}::UUID,${cursorName})`
            return await sql.unsafe(`FETCH ALL FROM ${cursorName}`);
        })

        if (result.length === 0) {
            return sendResponse(c, 404, "error", procces, "Get text news gagal!", "Get text news gagal!", null, "GET_TEXT_NEWS_ERROR");
        }

        return sendResponse(c, 200, "success", procces, "Get text news berhasil!", "Get text news berhasil!", result[0], "GET_TEXT_NEWS_SUCCESS");
    } catch (error: any) {
        if (error.name === "PostgresError") {
            const o_message = error.message;
            const o_detail = error.detail;
            const o_hint = error.hint;
            const o_code = error.code;

            let statuscode = 500;
            if (o_code === "22P02" || o_code === "22023") statuscode = 400;

            const res_error_message = {
                message: o_message,
                ...(o_detail && { detail: o_detail }),
                ...(o_hint && { hint: o_hint }),
            };

            return sendResponse(c, statuscode, "error", procces, "Get text news gagal!", "Get text news gagal!", res_error_message, "GET_TEXT_NEWS_ERROR");
        }
        return sendResponse(c, 500, "error", procces, "Get text news gagal!", "Get text news gagal!", null, "GET_TEXT_NEWS_ERROR");
    }
}
