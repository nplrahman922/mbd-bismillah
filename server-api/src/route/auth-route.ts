import { Hono } from "hono";
import { userlogin } from "@/controller/auth/login"
import { userlogout } from "@/controller/auth/logout";
import { userrefresh } from "@/controller/auth/refresh";

const authApp = new Hono().basePath('/api/v1/auth');
// defisini rute api auth 
authApp.post('/login', userlogin);
authApp.delete('/logout', userlogout);
authApp.post('/refresh', userrefresh);

export default authApp;
