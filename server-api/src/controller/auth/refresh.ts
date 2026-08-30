import { Context } from "hono";
import { sendResponse } from "@/logs/logs-system";
import { adminsql } from "@/db/connection";

export const userrefresh = async (c: Context) => {
    const procces = 'REFRESH TOKEN'
    try {
        const authHeader = c.req.header("Authorization");
        
        if (!authHeader || !authHeader.startsWith("Bearer ")) {
            return sendResponse(c , 401 , 'error' , procces , 'Refresh token gagal!' , 'Refresh token gagal!' , null , 'REFRESH_TOKEN_ERROR');
        }

        const token = authHeader.split(" ")[1];
        
        const refresh_query = await adminsql.begin(async(sql) => {
            await sql`SELECT set_config('app.current_token', ${token}::TEXT, true)`;
            return await sql`CALL refresh_expired_token( NULL , NULL )`;
        })
        
        const data = refresh_query[0];
        const { v_message , v_new_token } = data ;

        const res_payload = {
            message : v_message,
            new_token : v_new_token
        }

        return sendResponse(c , 200 , 'success' , procces , 'Refresh token berhasil!' , 'Refresh token berhasil!' , res_payload , 'REFRESH_TOKEN_SUCCESS');
    } catch (error: any) {

        console.log("DEBUG ERROR", error);
        
        if(error.name === 'PostgresError'){
            const o_message = error.message;
            const o_detail = error.detail;
            const o_hint = error.hint;
            const o_code = error.code;
            
            let statuscode = 500;

            if (o_code === "P0002") {    
                statuscode = 400;            
            }

            const res_error_message = {
                message : o_message,
                ...(o_detail && {detail : o_detail}),
                ...(o_hint && {hint : o_hint})
            }
            
            return sendResponse(c , statuscode , 'error' , procces , 'Refresh token gagal!' , 'Refresh token gagal!' , res_error_message , 'REFRESH_TOKEN_ERROR');
        }
        return sendResponse(c , 500 , 'error' , procces , 'Refresh token gagal!' , 'Refresh token gagal!' , null , 'REFRESH_TOKEN_ERROR');
    }
}