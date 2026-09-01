CREATE PROCEDURE get_content_news(
    IN p_id_article UUID DEFAULT NULL,
    INOUT p_result REFCURSOR DEFAULT 'cursor_get_content_default'
)
SECURITY INVOKER
SET search_path = public
LANGUAGE plpgsql
AS $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM article
        WHERE id_article = p_id_article
    ) THEN
        OPEN p_result FOR
        SELECT
            u.fullname AS author,
            a.title,
            a.content,
            a.created_at
        FROM article a JOIN users u ON a.owner_id = u.id_user
        WHERE a.id_article = p_id_article;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM article
        WHERE id_article = p_id_article
    ) THEN
        RAISE EXCEPTION 'INVALID ARTICLE ID'
        USING DETAIL = 'Article ID tidak ditemukan!',
        ERRCODE = '22023';
    END IF;

END;
$$;