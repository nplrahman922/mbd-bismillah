CREATE OR REPLACE PROCEDURE insert_photo_article(
    IN p_id_article UUID,
    IN p_img_ext TEXT,
    OUT v_message TEXT,
    OUT v_new_img_url TEXT
)
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
    v_id_user UUID;
    v_new_name_img TEXT;
BEGIN
    v_id_user := check_owner_id();

    IF p_id_article IS NULL THEN
        RAISE EXCEPTION 'ID ARTIKEL TIDAK BOLEH KOSONG'
        USING DETAIL = 'ID artikel tidak boleh kosong!',
              HINT = 'Silahkan cek kembali input anda!',
              ERRCODE = '22P02';
    END IF;

    IF p_img_ext IS NULL THEN
        RAISE EXCEPTION 'EKSTENSI GAMBAR TIDAK BOLEH KOSONG'
        USING DETAIL = 'Ekstensi gambar tidak boleh kosong!',
              HINT = 'Silahkan cek kembali input anda!',
              ERRCODE = '22P02';
    END IF;

    IF EXISTS (SELECT 1 FROM article WHERE id_article = p_id_article AND img_article IS NOT NULL)
    THEN
        RAISE EXCEPTION 'FOTO ARTIKEL SUDAH ADA'
        USING DETAIL = 'Foto artikel sudah ada!',
              HINT = 'Silahkan cek kembali input anda!, atau gunakan endpoint untuk update foto!',
              ERRCODE = '22P02';
    END IF;

    v_new_name_img := CONCAT(p_id_article, '-', gen_random_uuid(), '.', p_img_ext);
    
    UPDATE article
    SET img_article = v_new_name_img
    WHERE id_article = p_id_article
      AND owner_id = v_id_user
    RETURNING img_article INTO v_new_img_url;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'ARTIKEL TIDAK DITEMUKAN'
        USING DETAIL = 'Artikel tidak ditemukan atau bukan milik anda!',
              HINT = 'Silahkan cek kembali input anda!',
              ERRCODE = '22P02';
    END IF;

    v_message := 'Gambar berhasil ditambahkan!';
END;
$$;

CREATE PROCEDURE cancel_insert_img (
    IN p_id_article UUID,
    IN p_img_name TEXT,
    OUT v_message TEXT
)
LANGUAGE plpgsql
AS $$
DECLARE
BEGIN
    UPDATE article
    SET img_article = NULL
    WHERE id_article = p_id_article
      AND img_article = p_img_name;
      
    IF NOT FOUND THEN
        RAISE EXCEPTION 'ARTIKEL TIDAK DITEMUKAN'
        USING DETAIL = 'Artikel tidak ditemukan atau bukan milik anda!',
              HINT = 'Silahkan cek kembali input anda!',
              ERRCODE = '22P02';
    END IF;

    v_message := 'Gambar berhasil direset ulang kembali';
END;
$$;