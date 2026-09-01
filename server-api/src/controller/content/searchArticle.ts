import { Context } from "hono";
import { randomUUID } from "node:crypto";
import { adminsql } from "@/db/connection";
import { sendResponse } from "@/logs/logs-system";
import { ArticleQueryBody } from "@/controller/type";

const parseNameList = (raw?: string[]): string[] | null => {
    if (!raw || !Array.isArray(raw)) return null;
    const names = [...new Set(raw.map((v) => String(v).trim()).filter((v) => v.length > 0))];
    return names.length > 0 ? names : null;
};

export const searchArticle = async (c: Context) => {
    const process = "SEARCH ARTICLE";
    try {
        let body: ArticleQueryBody = {};
        try {
            body = await c.req.json<ArticleQueryBody>();
        } catch {
            body = {};
        }

        const keyword = body.keyword?.trim() || null;
        const categoryNames = parseNameList(body.categories);
        const tagNames = parseNameList(body.tags);

        const limit = body.limit ?? 10;
        const offset = body.offset 

        if (offset === undefined) {
            return sendResponse(c, 400, "error", process, "Offset tidak boleh undefined!", "Offset tidak boleh undefined!", null, "OFFSET_UNDEFINED");
        }

        const result = await adminsql.begin(async (sql) => {
            const validation = await sql`
                CALL validate_resolve_filters(${categoryNames}::TEXT[], ${tagNames}::TEXT[],NULL,NULL,NULL,NULL)
            `;
            const {
                o_category_ids: categoryIds,
                o_tag_ids: tagIds,
                o_missing_categories: missingCategories,
                o_missing_tags: missingTags,
            } = validation[0];

            if (missingCategories && missingCategories.length > 0) {
                return { error: "CATEGORY_NOT_FOUND" as const, missing_categories: missingCategories };
            }
            if (missingTags && missingTags.length > 0) {
                return { error: "TAG_NOT_FOUND" as const, missing_tags: missingTags };
            }

            const countResult = await sql`
                CALL search_count_articles(NULL,${keyword}::TEXT, ${categoryIds}::INT[], ${tagIds}::INT[])
            `;
            const totalMatching: number = countResult[0]?.o_total ?? 0;

            const cursorName = `cursor_${randomUUID().replace(/-/g, "_")}`;

            await sql`CALL search_get_articles(
                ${limit}::INT,
                ${offset}::INT,
                ${keyword}::TEXT,
                ${categoryIds}::INT[],
                ${tagIds}::INT[],
                ${cursorName}::REFCURSOR
            )`;

            const rows = await sql.unsafe(`FETCH ALL FROM ${cursorName}`);

            return {
                error: null,
                records: rows,
                totalMatching,
            };
        });

        if (result.error === "CATEGORY_NOT_FOUND") {
            return sendResponse(c, 400, "error", process, "Ada kategori yang tidak ditemukan!", "Ada kategori yang tidak ditemukan!", { missing_categories: result.missing_categories }, "CATEGORY_NOT_FOUND");
        }
        if (result.error === "TAG_NOT_FOUND") {
            return sendResponse(c, 400, "error", process, "Ada tag yang tidak ditemukan!", "Ada tag yang tidak ditemukan!", { missing_tags: result.missing_tags }, "TAG_NOT_FOUND");
        }

        return sendResponse(c, 200, "success", process, "Pencarian artikel berhasil!", "Pencarian artikel berhasil!", { totalMatching: result.totalMatching, records: result.records }, "SEARCH_ARTICLE_SUCCESS");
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

            return sendResponse(c, statuscode, "error", process, "Pencarian artikel gagal!", "Pencarian artikel gagal!", res_error_message, "SEARCH_ARTICLE_ERROR");
        }
        return sendResponse(c, 500, "error", process, "Pencarian artikel gagal!", "Pencarian artikel gagal!", null, "SEARCH_ARTICLE_ERROR");
    }
};