CREATE VIEW v_article_summary AS
SELECT 
    a.id_article,
    a.title,
    a.summary,
    a.created_at,
    u.fullname AS author_name,
    COALESCE(
        (SELECT json_agg(json_build_object('id', c.id_category, 'name', c.category_type))
         FROM ar_category ac
         JOIN category c ON ac.category_id = c.id_category
         WHERE ac.article_id = a.id_article), '[]'::json
    ) AS categories,
    COALESCE(
        (SELECT json_agg(json_build_object('id', t.id_tag, 'name', t.tag_name))
         FROM at_tag att
         JOIN tag t ON att.tag_id = t.id_tag
         WHERE att.article_id = a.id_article), '[]'::json
    ) AS tags,
    a.img_article
FROM 
    article a
JOIN 
    users u ON a.owner_id = u.id_user
WHERE 
    u.is_deleted = false;