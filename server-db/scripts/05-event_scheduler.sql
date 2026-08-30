CREATE EXTENSION IF NOT EXISTS pg_cron;

CREATE FUNCTION hapus_token_expired()
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_job_id INT;
    v_result TEXT;
BEGIN

    SELECT cron.schedule('hapus-token-expired', '* * * * *', $query$
        DELETE FROM token WHERE expired_at < NOW();
    $query$) INTO v_job_id;
    
    v_result := 'Sukses membersihkan token expired dengan JOB ID: ' || v_job_id;
    RETURN v_result;
EXCEPTION
    WHEN OTHERS THEN
        RETURN 'Gagal membersihkan token expired: ' || SQLERRM;
END;
$$;

SELECT hapus_token_expired();
