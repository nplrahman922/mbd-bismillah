ALTER TABLE article ENABLE ROW LEVEL SECURITY;
ALTER TABLE role ENABLE ROW LEVEL SECURITY; 
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE category ENABLE ROW LEVEL SECURITY;
ALTER TABLE tag ENABLE ROW LEVEL SECURITY;
ALTER TABLE ar_category ENABLE ROW LEVEL SECURITY;
ALTER TABLE at_tag ENABLE ROW LEVEL SECURITY;
ALTER TABLE token ENABLE ROW LEVEL SECURITY;

CREATE POLICY "writter hanya bisa hapus artikelnya sendiri" ON article
FOR DELETE
USING (
    is_writter()
);

CREATE POLICY "writter hanya bisa insert artikelnya sendiri" ON article 
FOR INSERT
WITH CHECK (
    is_writter() AND owner_id = user_now()
);

CREATE POLICY "Semua orang bisa baca article" ON article
FOR SELECT
USING (
    true
);

CREATE POLICY "semua orang bisa lihat tag" ON tag
FOR SELECT
USING (
    true
);

CREATE POLICY "semua orang bisa lihat category" ON category
FOR SELECT
USING (
    true
);

CREATE POLICY "semua orang bisa lihat relasi tag" ON at_tag
FOR SELECT
USING (
    true
);

CREATE POLICY "semua orang bisa lihat relasi category" ON ar_category
FOR SELECT
USING (
    true
);

CREATE POLICY "user bisa update expired token" ON token
FOR UPDATE
USING (
    owner_id = user_now()
);

CREATE POLICY "user bisa cek token sendiri" ON token
FOR SELECT
USING (
    owner_id = user_now()
);

CREATE POLICY "user bisa input relasi tag" ON at_tag
FOR INSERT
WITH CHECK (
    user_now() IS NOT NULL
);

CREATE POLICY "user bisa input relasi category" ON ar_category
FOR INSERT
WITH CHECK (
    user_now() IS NOT NULL
);
