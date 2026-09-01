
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
('SayaAkanLawan@solo.com', encode(digest('Adminpenulis123..', 'md5'), 'hex'), 'penulis solo', 1),
('RaraKirana@solo.com', encode(digest('RaraNulisTerus123', 'md5'), 'hex'), 'Rara Kirana', 1),
('DimasPrasetyo@solo.com', encode(digest('DimasNgetikCepat123', 'md5'), 'hex'), 'Dimas Prasetyo', 1),
('SayaAdminBang@solo.com', encode(digest('Adminberkelas123..', 'md5'), 'hex'), 'Admin Solo', 2),
('JonnDohe@gmail.xyz' , encode(digest('JohnDoetemplatewajib123' , 'md5'), 'hex'), 'John Doe' , 2),
('MbakEkoMbakEko@gmail.xyz', encode(digest('MbakEkombak123', 'md5'), 'hex'), 'Mbak Eko' , 2) ;

--  buat category default !!!
INSERT INTO category (category_type, category_desc)
VALUES
('Teknologi', 'Teks berita tentang teknologi'),
('Olahraga', 'Teks berita tentang olahraga'),
('Hiburan', 'Teks berita tentang hiburan'),
('Politik', 'Teks berita tentang politik dan pemerintahan'),
('Kesehatan', 'Teks berita tentang kesehatan dan gaya hidup sehat'),
('Pendidikan', 'Teks berita tentang pendidikan dan dunia akademik'),
('Ekonomi', 'Teks berita tentang ekonomi dan bisnis'),
('Kuliner', 'Teks berita tentang makanan dan minuman'),
('Lingkungan', 'Teks berita tentang lingkungan hidup dan iklim'),
('Otomotif', 'Teks berita tentang kendaraan dan industri otomotif');

--  buat tag default !!!
INSERT INTO tag (tag_name, tag_desc)
VALUES
('#SafeBumiKita', 'Untuk menampung konten tentang kampanye kesadaran lingkungan dan pelestarian bumi.'),
('#PadelFun', 'Tren Padel Padelan pada Gen-Z sekarang'),
('#Demo27', 'Demo tanggal 27 agustus 2026 terkait RUU Perampasan Aset'),
('#Karhutla2026' , 'Kebakaran hebat yang melanda kalimantan dan pulau Sumatra , NTT , dst pada tahun 2026'),
('#MemeTikTok', 'Tentang Meme dan FYP yang lagi VIRAL di TikTok'),
('#AIBoom', 'Perkembangan dan tren teknologi AI yang lagi ramai dibahas'),
('#IHSGHariIni', 'Pergerakan Indeks Harga Saham Gabungan dan pasar modal Indonesia'),
('#PilkadaUpdate', 'Berita seputar dinamika politik daerah dan pemilihan kepala daerah'),
('#StartupLokal', 'Kabar seputar startup dan UMKM digital Indonesia'),
('#WisataKuliner', 'Rekomendasi dan cerita seputar tempat makan dan jajanan lokal');

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Terjadi kesalahan , transaksi digagalkan!';
        ROLLBACK;
END;
$$;
