
CREATE EXTENSION IF NOT EXISTS pgcrypto;
DO $$
BEGIN
-- Nambahin role biar bisa jalan ( role ini mutlak bub admin aja gaboleh ubah T_T)
INSERT INTO role (role)
VALUES
('writter'),
('admin'); -- gunanya di api buat pembanding siapa yang bisa pake api POST/api/v1/content/article

-- Buat admin default ya!!
INSERT INTO users (email , password , fullname, role )
VALUES
('SayaAdminBang@solo.com', encode(digest('Adminberkelas123..', 'md5'), 'hex'), 'Admin Solo', 2),
('SayaAkanLawan@solo.com', encode(digest('Adminpenulis123..', 'md5'), 'hex'), 'penulis solo', 1);

--  buat category default !!!
INSERT INTO category (category_type, category_desc)
VALUES
('Teknologi', 'Teks berita tentang teknologi'),
('Olahraga', 'Teks berita tentang olahraga'),
('Hiburan', 'Teks berita tentang hiburan');

--  buat tag default !!!
INSERT INTO tag (tag_name, tag_desc)
VALUES
('#SafeBumiKita', 'Untuk menampung konten tentang kampanye kesadaran lingkungan dan pelestarian bumi.'),
('#PadelFun', 'Tren Padel Padelan pada Gen-Z sekarang'),
('#Demo27', 'Demo tanggal 27 agustus 2026 terkait RUU Perampasan Aset'),
('#Karhutla2026' , 'Kebakaran hebat yang melanda kalimantan dan pulau Sumatra , NTT , dst pada tahun 2026'),
('#MemeTikTok', 'Tentang Meme dan FYP yang lagi VIRAL di TikTok');

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Terjadi kesalahan , transaksi digagalkan!';
        ROLLBACK;
END;
$$;
