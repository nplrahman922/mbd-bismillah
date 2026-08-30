import { Hono } from "hono";
import { insertTextNews } from "@/controller/content/insertTextNews";

const contentApp = new Hono().basePath('/api/v1/content');
// define rute api content 

contentApp.post('/textnews', insertTextNews);
export default contentApp;
