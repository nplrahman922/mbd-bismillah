CREATE FUNCTION validate_search_article(
    p_limit INT,
    p_offset INT
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
BEGIN
    IF p_limit IS NULL OR p_limit <= 0 OR p_limit > 100 THEN
        RAISE EXCEPTION 'INVALID LIMIT'
        USING DETAIL = 'Limit harus antara 1 - 100!',
        ERRCODE = '22023';
    END IF;

    IF p_offset IS NULL OR p_offset < 0 THEN
        RAISE EXCEPTION 'INVALID OFFSET'
        USING DETAIL = 'Offset tidak boleh negatif!',
        ERRCODE = '22023';
    END IF;

    RETURN true;
END;
$$;

CREATE PROCEDURE search_get_articles(
    IN p_limit INT ,
    IN p_offset INT,
    IN p_keyword TEXT DEFAULT NULL,
    IN p_category_ids INT[] DEFAULT NULL,
    IN p_tag_ids INT[] DEFAULT NULL,
    INOUT p_result REFCURSOR DEFAULT 'cursor_search_default'
)
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
BEGIN
    PERFORM validate_search_article(p_limit, p_offset);
    OPEN p_result FOR
    SELECT
        v.id_article,
        v.title,
        v.summary,
        v.img_article,
        v.created_at,
        v.author_name,
        v.categories,
        v.tags
    FROM v_article_summary v
    WHERE (
            p_keyword IS NULL OR p_keyword = ''
            OR to_tsvector('indonesian', v.title) @@ plainto_tsquery('indonesian', p_keyword)
          )
      AND (p_category_ids IS NULL OR EXISTS (
            SELECT 1 FROM ar_category ac
            WHERE ac.article_id = v.id_article AND ac.category_id = ANY(p_category_ids)
        ))
      AND (p_tag_ids IS NULL OR EXISTS (
            SELECT 1 FROM at_tag att
            WHERE att.article_id = v.id_article AND att.tag_id = ANY(p_tag_ids)
        ))
    ORDER BY v.created_at DESC
    LIMIT p_limit
    OFFSET p_offset;
END;
$$;

CREATE PROCEDURE search_count_articles(
    OUT o_total INT,
    IN p_keyword TEXT DEFAULT NULL,
    IN p_category_ids INT[] DEFAULT NULL,
    IN p_tag_ids INT[] DEFAULT NULL
)
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
BEGIN
    SELECT COUNT(*)::INT
    INTO o_total
    FROM v_article_summary v
    WHERE (
            p_keyword IS NULL OR p_keyword = ''
            OR to_tsvector('indonesian', v.title) @@ plainto_tsquery('indonesian', p_keyword)
          )
      AND (p_category_ids IS NULL OR EXISTS (
            SELECT 1 FROM ar_category ac
            WHERE ac.article_id = v.id_article AND ac.category_id = ANY(p_category_ids)
        ))
      AND (p_tag_ids IS NULL OR EXISTS (
            SELECT 1 FROM at_tag att
            WHERE att.article_id = v.id_article AND att.tag_id = ANY(p_tag_ids)
        ));
END;
$$;