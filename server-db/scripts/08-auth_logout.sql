CREATE PROCEDURE logout_users(
    IN p_token TEXT,
    OUT v_message TEXT
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN

    PERFORM token_after_check(p_token);

    DELETE FROM token
    WHERE token = p_token;
    
    v_message := 'Logout berhasil!';

END;
$$;


CREATE FUNCTION token_after_check(p_token TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public

AS $$
BEGIN
    IF NOT EXISTS (
        SELECT 'a' FROM token WHERE token = p_token
    ) THEN
        RAISE EXCEPTION 'TOKEN NOT FOUND'
        USING DETAIL = 'Token tidak ditemukan!',
        HINT = 'Silahkan cek kembali token anda!',
        ERRCODE = '22P02';
    END IF;
    RETURN true;
END;
$$;
