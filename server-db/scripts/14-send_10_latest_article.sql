CREATE PROCEDURE get_filtered_articles(
    IN p_limit INT DEFAULT 10,
    IN p_offset INT DEFAULT 0,
    IN p_category_ids INT[] DEFAULT NULL, 
    IN p_tag_ids INT[] DEFAULT NULL,
    INOUT p_result REFCURSOR DEFAULT 'cursor_default_aja'
)
SECURITY INVOKER
SET search_path = public
LANGUAGE plpgsql
AS $$
BEGIN

    OPEN p_result FOR
    SELECT 
        v.id_article,
        v.title,
        v.summary,
        v.created_at,
        v.author_name,
        v.categories,
        v.tags
    FROM 
        v_article_summary v
    WHERE 
        (p_category_ids IS NULL OR EXISTS (
            SELECT 1 FROM ar_category ac 
            WHERE ac.article_id = v.id_article AND ac.category_id = ANY(p_category_ids)
        ))
        AND 
        (p_tag_ids IS NULL OR EXISTS (
            SELECT 1 FROM at_tag att 
            WHERE att.article_id = v.id_article AND att.tag_id = ANY(p_tag_ids)
        ))
    ORDER BY 
        v.created_at DESC
    LIMIT p_limit
    OFFSET p_offset;
END;
$$;

CREATE PROCEDURE validate_resolve_filters(
    IN p_category_names TEXT[],
    IN p_tag_names TEXT[],
    OUT o_category_ids INT[],
    OUT o_tag_ids INT[],
    OUT o_missing_categories TEXT[],
    OUT o_missing_tags TEXT[]
)
SECURITY INVOKER
SET search_path = public
LANGUAGE plpgsql
AS $$
BEGIN
    o_category_ids := NULL;
    o_tag_ids := NULL;
    o_missing_categories := NULL;
    o_missing_tags := NULL;
 
    IF p_category_names IS NOT NULL THEN
        SELECT array_agg(id_category)
        INTO o_category_ids
        FROM category
        WHERE category_type = ANY(p_category_names);
 
        SELECT array_agg(name)
        INTO o_missing_categories
        FROM unnest(p_category_names) AS name
        WHERE name NOT IN (
            SELECT category_type
            FROM category
            WHERE category_type = ANY(p_category_names)
        );
    END IF;

    IF p_tag_names IS NOT NULL THEN
        SELECT array_agg(id_tag)
        INTO o_tag_ids
        FROM tag
        WHERE tag_name = ANY(p_tag_names);
 
        SELECT array_agg(name)
        INTO o_missing_tags
        FROM unnest(p_tag_names) AS name
        WHERE name NOT IN (
            SELECT tag_name
            FROM tag
            WHERE tag_name = ANY(p_tag_names)
        );
    END IF;
END;
$$;

CREATE PROCEDURE count_filtered_articles(
    IN p_category_ids INT[],
    IN p_tag_ids INT[],
    OUT o_total INT
)
SECURITY INVOKER
SET search_path = public
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT COUNT(*)::INT
    INTO o_total
    FROM v_article_summary v
    WHERE
        (p_category_ids IS NULL OR EXISTS (
            SELECT 1 FROM ar_category ac
            WHERE ac.article_id = v.id_article AND ac.category_id = ANY(p_category_ids)
        ))
        AND
        (p_tag_ids IS NULL OR EXISTS (
            SELECT 1 FROM at_tag att
            WHERE att.article_id = v.id_article AND att.tag_id = ANY(p_tag_ids)
        ));
END;
$$;