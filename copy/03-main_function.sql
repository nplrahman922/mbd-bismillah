-- buat fungsi cek uuid user sekarang bub T_T
CREATE OR REPLACE FUNCTION user_now()
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public

AS $$
BEGIN
    RETURN current_setting('app.user_id_now')::UUID;
END;
$$;

-- --  buat fungsi check admin
-- CREATE OR REPLACE FUNCTION is_admin()
-- RETURNS BOOLEAN 
-- LANGUAGE plpgsql
-- SECURITY DEFINER
-- SET search_path = public

-- AS $$
-- DECLARE
--     is_admin BOOLEAN;

-- BEGIN
--     SELECT EXISTS ( 
--         JOIN role r ON r.id_role = u.role
--         WHERE r.role = 'admin'
--         AND u.id_user = user_now()
--     ) INTO is_admin;

--     RETURN is_admin;
-- END;
-- $$;


-- buat fungsi is_user()
CREATE OR REPLACE FUNCTION is_user()
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public

AS $$
DECLARE
    is_user BOOLEAN;
BEGIN
    SELECT EXISTS(
        SELECT 1 FROM users u
        JOIN role r on u.role = r.id_role
        AND u.id_user = user_now()
    ) INTO is_user;

    RETURN is_user;
END;
$$;

--  buat fungsi check writter
CREATE OR REPLACE FUNCTION is_writter()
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
    WHERE r.role = 'writter'
    AND u.id_user = user_now()
   ) INTO is_writter;

   RETURN is_writter;
END;
$$;

