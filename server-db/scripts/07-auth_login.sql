-- data masuk email dan password :v
-- data out token , email , name , role T_T , message

CREATE PROCEDURE login_users(
    IN p_email VARCHAR(255),
    IN p_password VARCHAR(255),
    OUT v_email VARCHAR(255),
    OUT v_name VARCHAR(255),
    OUT v_token TEXT,
    OUT v_role VARCHAR(50),
    OUT v_message TEXT
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_id_user UUID;
    v_password_hash_md5 TEXT;
BEGIN
    PERFORM email_and_password_validation(p_password, p_email);

    v_password_hash_md5 := encode(digest(p_password, 'md5'), 'hex');

    SELECT u.id_user, u.email, u.fullname, r.role 
    INTO v_id_user, v_email, v_name, v_role
    FROM users u 
    JOIN role r ON u.role = r.id_role
    WHERE u.email = p_email AND u.password = v_password_hash_md5;

    PERFORM user_after_check(v_id_user, v_email, v_name, v_role);

    PERFORM check_token_login(v_id_user);

    INSERT INTO token(owner_id, token)
	    VALUES(v_id_user, gen_random_uuid())
	    RETURNING token.token INTO v_token;

    v_message := 'Login berhasil!';
END;
$$;

CREATE FUNCTION email_and_password_validation(p_password VARCHAR(255) ,p_email VARCHAR(255))
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public

AS $$
DECLARE
    is_valid BOOLEAN;
BEGIN

    IF p_password IS NULL OR p_email IS NULL THEN
        RAISE EXCEPTION 'ERROR INPUT'
        USING DETAIL = 'Password atau email tidak boleh kosong!',
        ERRCODE = '22P02';
    END IF;

    IF length(p_password) < 8 THEN
        RAISE EXCEPTION 'INVALID PASSWORD'
        USING DETAIL = 'Password harus lebih dari 8 karakter!',
        ERRCODE = '22023';
    END IF;

    IF p_password !~ '[0-9]' OR p_password !~ '[A-Z]' THEN
        RAISE EXCEPTION 'INVALID PASSWORD'
        USING DETAIL = 'Password harus memiliki huruf besar dan angka!',
        ERRCODE = '22P02';
    END IF;

    IF p_email !~ '@' OR p_email !~ '\.' THEN
        RAISE EXCEPTION 'INVALID EMAIL'
        USING DETAIL = 'Email tidak valid!',
        ERRCODE = '22P02';
    END IF;

    RETURN true;
END;
$$;

CREATE FUNCTION user_after_check(v_id_user UUID, v_email VARCHAR(255), v_name VARCHAR(255), v_role VARCHAR(50))
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public

AS $$
BEGIN
    IF  v_id_user IS NULL OR v_email IS NULL OR v_name IS NULL THEN
        RAISE EXCEPTION 'USER NOT FOUND'
        USING DETAIL = 'User tidak ditemukan!',
        HINT = 'Silahkan cek kembali email dan password anda!',
        ERRCODE = '22P02';
    END IF;

    RETURN true;
END;
$$;

CREATE FUNCTION check_token_login(p_id_user UUID)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM token
        WHERE owner_id = p_id_user
    ) THEN
        DELETE FROM token
        WHERE owner_id = p_id_user;

        RAISE NOTICE 'Token lama berhasil dihapus!';
    END IF;

    RETURN true;
END;
$$;

-- Fungsi Trigger untuk update user_last_active 

CREATE FUNCTION update_user_last_active()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    UPDATE users
    SET last_active = NOW()
    WHERE id_user = NEW.owner_id;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trigger_update_last_active
AFTER INSERT ON token
FOR EACH ROW
EXECUTE FUNCTION update_user_last_active();
