CREATE OR REPLACE FUNCTION check_owner_id()
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_id_user UUID;
    check_writter BOOLEAN;
BEGIN
    v_id_user := user_now();
    check_writter := is_writter();

    IF check_writter IS FALSE 
    THEN
        RAISE EXCEPTION 'UNAUTHORIZED'
        USING DETAIL = 'Anda tidak memiliki akses untuk membuat artikel!',
              HINT = 'Silahkan login kembali sebagai writter!',
              ERRCODE = '22P02';
    END IF;

    IF v_id_user IS NULL
    THEN
        RAISE EXCEPTION 'TOKEN NOT FOUND'
        USING DETAIL = 'Token tidak ditemukan!',
              HINT = 'Silahkan cek kembali token anda!',
              ERRCODE = '22P02';
    END IF;

    RETURN v_id_user;
END;
$$;

CREATE OR REPLACE FUNCTION insert_tag(v_id_article UUID, v_list_tag TEXT[])
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_tag TEXT;
    v_tag_id INT;
BEGIN
    IF v_list_tag IS NOT NULL AND array_length(v_list_tag, 1) > 0
    THEN
        FOREACH v_tag IN ARRAY v_list_tag
        LOOP
            SELECT id_tag INTO v_tag_id FROM tag WHERE tag_name = v_tag;

            IF NOT FOUND THEN
                RAISE EXCEPTION 'TAG "%" NOT FOUND', v_tag
                USING DETAIL = 'Tag tidak ditemukan!',
                      HINT = 'Silahkan cek kembali input tag anda!',
                      ERRCODE = '22P02';
            END IF;

            INSERT INTO at_tag (article_id, tag_id)
            VALUES (v_id_article, v_tag_id);
        END LOOP;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION insert_category(v_id_article UUID, v_list_category TEXT[])
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_category TEXT;
    v_category_id INT;
BEGIN
    IF v_list_category IS NOT NULL AND array_length(v_list_category, 1) > 0
    THEN
        FOREACH v_category IN ARRAY v_list_category
        LOOP
            SELECT id_category INTO v_category_id FROM category WHERE category_type = v_category;

            IF NOT FOUND THEN
                RAISE EXCEPTION 'CATEGORY "%" NOT FOUND', v_category
                USING DETAIL = 'Category tidak ditemukan!',
                      HINT = 'Silahkan cek kembali input category anda!',
                      ERRCODE = '22P02';
            END IF;

            INSERT INTO ar_category (article_id, category_id)
            VALUES (v_id_article, v_category_id);
        END LOOP;
    END IF;
END;
$$;

CREATE PROCEDURE insert_new_article(
    IN p_title VARCHAR(255),
    IN p_summary TEXT,
    IN p_content JSON,
    IN p_list_tag TEXT[],
    IN p_list_category TEXT[],
    OUT v_message TEXT,
    OUT v_title VARCHAR(255),
    OUT v_article_id UUID
)
SECURITY INVOKER
SET search_path = public
LANGUAGE plpgsql
AS $$
DECLARE
    v_id_user UUID;
    v_id_article UUID;
BEGIN
    v_id_user := check_owner_id();

    IF p_title IS NULL OR p_content IS NULL
    THEN
        RAISE EXCEPTION 'INVALID INPUT!'
        USING DETAIL = 'Input tidak boleh ada yang NULL!',
              HINT = 'Silahkan cek kembali input anda!',
              ERRCODE = '22P02';
    END IF;

    INSERT INTO article (
        owner_id, title, summary, content
    ) VALUES (
        v_id_user, p_title, p_summary, p_content
    )
    RETURNING id_article, title INTO v_id_article, v_title;

    PERFORM insert_tag(v_id_article, p_list_tag);
    PERFORM insert_category(v_id_article, p_list_category);

    v_article_id := v_id_article;
    v_message := 'Artikel berhasil dibuat';
END;
$$;