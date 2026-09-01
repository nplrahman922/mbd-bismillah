CREATE PROCEDURE delete_text_news(
    IN p_id_article UUID,
    OUT v_message TEXT
)
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
    v_id_user UUID;
BEGIN
    v_id_user := check_owner_id();

    IF NOT EXISTS (
        SELECT 'a' FROM article
        WHERE id_article = p_id_article
    ) THEN
        RAISE EXCEPTION 'INVALID ARTICLE ID'
        USING DETAIL = 'Article ID tidak ditemukan!',
        ERRCODE = '22023';
    END IF;

    DELETE FROM article
    WHERE id_article = p_id_article AND owner_id = v_id_user;

    IF NOT FOUND 
    THEN 
        RAISE EXCEPTION 'INVALID AUTHORIZATION'
        USING DETAIL = 'Anda tidak memiliki akses untuk menghapus artikel ini!',
        ERRCODE = '23502';
    END IF;

    v_message := 'Artikel berhasil dihapus!';
END;
$$;