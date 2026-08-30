import { Context } from "hono";
import { sendResponse } from "@/logs/logs-system";
import { adminsql } from "@/db/connection";
import { logoutpayload } from "../type";

export const userlogout = async (c: Context) => {
    const procces = 'LOGOUT'

    try {
        const payload = await c.req.json() as logoutpayload;

        const token = payload.token ;
        
        const logout_query = await adminsql`CALL logout_users(${token}::TEXT , NULL)`

        const data = logout_query[0];
        const { v_message } = data;
        
        const res_payload = {
            message : v_message,
            status : 'success'
        }
        
        return sendResponse(c , 200 , 'success' , procces , v_message , 'Token berhasil dihapus!' , res_payload , 'LOGOUT_SUCCESS');
        
    } catch (error: any) {

        if(error.name === 'PostgresError') {
            const o_message = error.message;
            const code = error.code;
            const o_detail = error.detail;
            const o_hint = error.hint;

            let statuscode = 500;

            switch (code) {
                case '22P02' :
                case '22023' :
                    statuscode = 400;
                    break;
                case 'P0001' :
                    statuscode = 403;
                    break;
                case '28P01' :
                    statuscode = 401;
                    break;
                default:
                    statuscode = 500;
                    break;
            }

            const res_error_message = {
                message : o_message,
                ...(o_detail && {detail : o_detail}),
                ...(o_hint && {hint : o_hint})
            }

            return sendResponse(c , statuscode , 'error' , procces , 'Logout gagal!' , 'Logout gagal!' , res_error_message , `ERROR CODE SQLSTATE : ${code}`);
        }

        return sendResponse(c , 500 , 'error' , procces , 'Logout gagal!' , 'Internal server error!' , null , '500');
        
    }
}