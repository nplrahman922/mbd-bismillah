import { Context } from "hono";
import { loginpayload } from "@/controller/type";
import { adminsql } from "@/db/connection";
import { sendResponse } from "@/logs/logs-system";
export const userlogin = async (c:Context) => {

    const procces = 'LOGIN'

    try {
        const payload = await c.req.json() as loginpayload;

        const {email , password} = payload;

        console.log(email , password);
    
        const login = await adminsql`
            CALL login_users(
                ${email}::VARCHAR, 
                ${password}::VARCHAR, 
                NULL, NULL, NULL, NULL, NULL
            )
        `;

        console.log("Login result:", login);

        const data = login[0];

        const {v_email , v_name , v_token , v_role , v_message } = data;

        const res_payload = {
            email : v_email,
            name : v_name,
            token : v_token,
            role : v_role
        }

        return sendResponse(c , 200 , 'success' , procces , v_message , `Login berhasil! untuk email ${email}` , res_payload , 'LOGIN_SUCCESS');

    } catch (error : any) {
        console.error("DEBUG ERROR", error);
        if (error.name === 'PostgresError'){
            const o_message = error.message;
            const code = error.code;
            const o_detail = error.detail;
            const o_hint = error.hint;

            let statuscode = 500;

            switch (code) {
                case '22P02' :
                case '22023' :
                case '22023' :
                    statuscode = 400;
                    break;
                case 'P001' : 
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


            return sendResponse(c , statuscode , 'error' , procces , 'Login gagal!' , 'Login gagal!' , res_error_message , 'LOGIN_ERROR');
        }

        return sendResponse(c , 500 , 'error' , procces , 'Login gagal!' , 'Internal server error!' , null , 'LOGIN_ERROR');
    }
}