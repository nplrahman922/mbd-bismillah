import {Context} from "hono";
import { adminsql } from "@/db/connection";
import { sendResponse } from "@/logs/logs-system";

export const deleteTextNews = async (c: Context) => {
    const process = 'DELETE TEXT NEWS';
    try{
        const authHeader = c.req.header('Authorization')
        if (!authHeader || !authHeader.startsWith('Bearer ')) {
            return sendResponse(c, 401, 'error', process, 'Header Authorization tidak valid!', 'Token tidak ditemukan atau tidak valid', null, 'AUTH_REQUIRED');
        }

        const token = authHeader.split(' ')[1];
        const article_id = c.req.param('id_article');

        if (!article_id || article_id.trim().length === 0) {
            return sendResponse(c, 400, 'error', process, 'Article ID tidak boleh kosong!', 'Article ID tidak boleh kosong!', null, 'INVALID_INPUT');
        }

         const delete_article = await adminsql.begin(async (sql) => {
            await sql`SELECT set_config('app.current_token', ${token}::TEXT, true)`;
            return await sql`CALL delete_text_news(${article_id}::UUID, NULL)`;
         });

         const delete_data = delete_article[0];
         const res_payload = {
            message : delete_data.v_message
         };

         return sendResponse(c, 200, 'success', process, 'Data berhasil dihapus!', 'Data berhasil dihapus!', res_payload, 'DELETE_SUCCESS');

    } catch (error: any) {
        console.error("DEBUG ERROR", error);
        if (error.name === 'PostgresError') {
            const o_message = error.message;
            const code = error.code;
            const o_detail = error.detail;
            const o_hint = error.hint;
            let statuscode = 500;
            switch (code) {
                case 'P001':
                    statuscode = 409;
                    break;
                case '22P02':
                case '23502':
                    statuscode = 400;
                    break;
                case 'P002':
                case '42P01':
                case '42S02':
                    statuscode = 404;
                    break;
                default:
                    statuscode = 500;
                    break;
            }
            const res_error_message = {
                message: o_message,
                ...(o_detail && { detail: o_detail }),
                ...(o_hint && { hint: o_hint })
            };
            return sendResponse(c, statuscode, 'error', process, 'Delete Text News gagal!', 'Delete Text News gagal!', res_error_message, 'DELETE_TEXT_NEWS_ERROR');
        }
        return sendResponse(c, 500, 'error', process, 'Delete Text News gagal!', 'Internal server error!', null, 'DELETE_TEXT_NEWS_ERROR');
    }
}
