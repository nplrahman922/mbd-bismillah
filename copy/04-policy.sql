ALTER TABLE article ENABLE ROW LEVEL SECURITY;
ALTER TABLE role ENABLE ROW LEVEL SECURITY; 
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE category ENABLE ROW LEVEL SECURITY;
ALTER TABLE tag ENABLE ROW LEVEL SECURITY;
ALTER TABLE ar_category ENABLE ROW LEVEL SECURITY;
ALTER TABLE ar_tag ENABLE ROW LEVEL SECURITY;


CREATE POLICY "Semua user bisa baca role"
ON role FOR SELECT
USING (
    true
);

CREATE POLICY "Writter hanya bisa lihat data dirinya sendiri"
ON users 
FOR SELECT
USING (
    id_user = user_now()
);

CREATE POLICY "Writter hanya bisa update data dirinya sendiri"
ON users 
FOR UPDATE
USING (
    id_user = user_now()
);

CREATE POLICY "Admin bisa baca data semua user" 
ON users
FOR SELECT
USING (
    is_admin()
);

CREATE POLICY "Writter bisa insert karyanya sendiri" ON article
FOR INSERT 
WITH CHECK(
    is_writter()
);

CREATE POLICY "Writter bisa edit karyanya sendiri" ON article
FOR UPDATE 
USING(
    is_writter()
);

CREATE POLICY "writter bisa hapus karyanya sendiri" ON article
FOR DELETE 
USING(
    is_writter()

);

CREATE POLICY "Admin bisa delete semua article" ON article
FOR DELETE 
USING(
    is_admin()
);

CREATE POLICY "Guest bisa baca bebas artikel" ON article 
FOR SELECT
USING (
    true
)

CREATE POLICY "Admin bisa update tags"
ON tag FOR UPDATE
USING(
    is_admin()
);

CREATE POLICY "Admin bisa tambah tags"
ON tag FOR INSERT
WITH CHECK(
    is_admin()
);

CREATE POLICY "Admin bisa delete tags"
ON tag FOR DELETE
USING(
    is_admin()
);


CREATE POLICY "Admin bisa update category"
ON category FOR UPDATE
USING(
    is_admin()
);

CREATE POLICY "Admin bisa tambah category"
ON category FOR INSERT
WITH CHECK(
    is_admin()
);

CREATE POLICY "Admin bisa delete category"
ON category FOR DELETE
USING(
    is_admin()
);

CREATE POLICY "User bisa lihat semua category" ON category
FOR SELECT
USING (
    is_user()
);

CREATE POLICY "User bisa lihat semua tag" ON tag
FOR SELECT
USING (
    is_user()
);

CREATE POLICY "User bisa apa aja di tabel relasi kategori" 
ON ar_category
FOR ALL
USING (
    is_user()
)
WITH CHECK (
    is_user()
);

CREATE POLICY "User bisa apa aja di tabel relasi tag" 
ON ar_tag
FOR ALL
USING (
    is_user()
)
WITH CHECK (
    is_user()
);





