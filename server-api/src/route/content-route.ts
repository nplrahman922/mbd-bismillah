import { Hono } from "hono";
import { insertTextNews } from "@/controller/content/insertTextNews";
import { insertArticleImg } from "@/controller/content/insertTextNewsImg";
import { searchArticle } from "@/controller/content/searchArticle";
import { sendTextNewsCard } from "@/controller/content/filterByCategoryOrTags";
import { getTextNews } from "@/controller/content/getTextNews";
import { deleteTextNews } from "@/controller/content/deleteTextNews";

const contentApp = new Hono().basePath('/api/v1/content');

contentApp.post('/textnews', insertTextNews);
contentApp.post('/textnews/img', insertArticleImg);
contentApp.query('/textnews/search', searchArticle);
contentApp.query('/textnews/filterbycategoryortags', sendTextNewsCard);
contentApp.get('/textnews/id/:id_article', getTextNews);
contentApp.delete('/textnews/:id_article', deleteTextNews);

export default contentApp;
