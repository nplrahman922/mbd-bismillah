CREATE PROCEDURE refresh_expired_token(
    OUT v_message VARCHAR(255),
    OUT v_new_token TEXT
)
LANGUAGE plpgsql
AS $$
DECLARE
v_token TEXT;
BEGIN
    v_token := NULLIF(current_setting('app.current_token', true), '');
    
    IF v_token IS NULL THEN
        RAISE EXCEPTION 'Token tidak ditemukan dalam sesi!';
    END IF;

    UPDATE token 
    SET expired_at = NOW() + interval '1 hours',
        token = gen_random_uuid() 
    WHERE token = v_token
    RETURNING token.token INTO v_new_token;
    
    IF NOT FOUND 
    THEN 
        RAISE EXCEPTION 'Token tidak ditemukan dalam sesi!'
        USING DETAIL = 'Token tidak ditemukan!',
        ERRCODE = 'P0002';
    END IF;

    v_message := 'Token berhasil di-refresh!';
END;
$$;