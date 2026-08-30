-- buat fungsi cek uuid user sekarang bub T_T
CREATE FUNCTION user_now()
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public

AS $$
DECLARE
    v_token TEXT;
    v_user_id UUID;
BEGIN
    
    v_token := NULLIF(current_setting('app.current_token', true), '');

    IF v_token IS NULL 
    THEN 
    RETURN NULL;
    END IF;

    SELECT owner_id INTO v_user_id
    FROM token
    WHERE token = v_token
        AND expired_at > NOW()
    LIMIT 1;

    RETURN v_user_id;

END;
$$;

--  buat fungsi check writter
CREATE FUNCTION is_writter()
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public

AS $$
DECLARE
    is_writter BOOLEAN;

BEGIN
   SELECT EXISTS (
    SELECT 1 FROM users u 
    JOIN role r ON  u.role = r.id_role
    WHERE u.id_user = user_now()
    AND r.role = 'writter'
   ) INTO is_writter;

   RETURN is_writter;
END;
$$;
