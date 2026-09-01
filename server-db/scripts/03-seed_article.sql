DO $$
BEGIN

INSERT INTO article (owner_id, title, summary, content, created_at)
VALUES
    ((SELECT id_user FROM users WHERE email = 'SayaAkanLawan@solo.com'),
     'AI Mulai Digunakan untuk Pantau Karhutla di Kalimantan',
     'Teknologi pemantauan berbasis AI kini dipakai mendeteksi titik api lebih cepat.',
     '{"kepala": "Sejumlah lembaga pemerintah dan swasta di Kalimantan mulai memanfaatkan teknologi kecerdasan buatan untuk memantau titik api secara real-time. Sistem ini menggabungkan citra satelit dengan algoritma pembelajaran mesin yang mampu mendeteksi anomali suhu permukaan tanah. Uji coba awal dilakukan di beberapa kabupaten yang selama ini menjadi langganan kebakaran hutan dan lahan. Menurut pengelola proyek, teknologi ini diharapkan bisa mempercepat respons pemadaman sebelum api meluas.", "tubuh": "Dalam simulasi yang dilakukan sepekan terakhir, sistem AI berhasil mendeteksi belasan titik api baru dalam hitungan menit setelah kemunculannya. Data tersebut langsung diteruskan ke posko pemadam terdekat lewat aplikasi khusus yang terhubung dengan perangkat lapangan. Tim teknis menyebut akurasi deteksi saat ini mencapai lebih dari delapan puluh persen, meski masih perlu penyesuaian pada kondisi cuaca berkabut. Pemerintah daerah menyatakan akan memperluas cakupan pemantauan ke wilayah rawan lainnya jika hasil uji coba ini terus menunjukkan perbaikan.", "ekor": "Inisiatif ini muncul di tengah kekhawatiran akan kembali meluasnya kebakaran hutan dan lahan seperti tahun-tahun sebelumnya. Sejumlah pegiat lingkungan menyambut baik langkah tersebut namun mengingatkan bahwa teknologi saja tidak cukup tanpa pengawasan di lapangan. Mereka mendorong agar temuan dari sistem AI ini juga dibarengi dengan penegakan hukum terhadap pelaku pembakaran lahan. Proyek ini rencananya akan dievaluasi kembali pada akhir musim kemarau tahun ini."}'::json,
     NOW() - interval '1 day'),

    ((SELECT id_user FROM users WHERE email = 'RaraKirana@solo.com'),
     'Robot Canggih Bantu Petugas Padamkan Api Hutan',
     'Robot pemadam eksperimental diuji coba di kawasan rawan karhutla.',
     '{"kepala": "Tim gabungan peneliti dan petugas pemadam kebakaran menguji coba purwarupa robot pemadam api di kawasan hutan yang rawan terbakar. Robot beroda rantai ini dirancang untuk masuk ke area yang sulit dijangkau manusia akibat asap tebal dan medan yang curam. Alat ini dilengkapi kamera termal serta tangki air bertekanan tinggi yang bisa disemprotkan dari jarak dekat. Uji coba pertama dilakukan di lahan gambut yang selama ini menjadi titik api langganan setiap musim kemarau.", "tubuh": "Selama uji coba, robot mampu bertahan hingga tiga jam di area bersuhu tinggi sebelum baterainya perlu diisi ulang. Petugas di lapangan menyebut kehadiran robot ini cukup membantu mengurangi risiko bagi personel yang biasanya harus mendekat langsung ke sumber api. Selain menyemprotkan air, robot juga mengirim data suhu dan sebaran asap secara langsung ke posko komando. Pengembang alat ini menargetkan produksi massal dalam waktu dua tahun ke depan jika pendanaan tambahan bisa diperoleh.", "ekor": "Proyek robot pemadam ini merupakan hasil kolaborasi antara kampus teknik dan badan penanggulangan bencana daerah. Sejumlah pihak berharap teknologi semacam ini bisa mengurangi jumlah korban jiwa di kalangan petugas pemadam setiap musim karhutla. Namun beberapa kalangan mengingatkan biaya perawatan dan operasional robot ini masih tergolong mahal untuk diterapkan secara luas. Evaluasi lanjutan akan dilakukan setelah musim kemarau tahun ini berakhir."}'::json,
     NOW() - interval '2 day'),

    ((SELECT id_user FROM users WHERE email = 'DimasPrasetyo@solo.com'),
     'Startup Lokal Luncurkan Aplikasi Pelacak Kualitas Udara',
     'Aplikasi ini membantu warga memantau kondisi udara akibat asap kebakaran.',
     '{"kepala": "Sebuah startup teknologi asal Kalimantan resmi meluncurkan aplikasi pemantau kualitas udara yang bisa diakses gratis oleh masyarakat umum. Aplikasi ini menampilkan indeks kualitas udara secara real-time berdasarkan data sensor yang dipasang di beberapa titik kota. Pengguna juga bisa melihat rekomendasi aktivitas luar ruangan sesuai tingkat polusi yang terdeteksi saat itu. Peluncuran aplikasi ini bertepatan dengan meningkatnya kekhawatiran warga terhadap dampak asap kebakaran hutan dan lahan.", "tubuh": "Dalam sepekan pertama peluncuran, aplikasi ini sudah diunduh oleh puluhan ribu pengguna di berbagai kota besar Kalimantan. Fitur notifikasi otomatis akan mengirimkan peringatan dini setiap kali kualitas udara di suatu wilayah memburuk drastis. Tim pengembang menyebut data yang ditampilkan bersumber dari sensor mandiri yang dikalibrasi berkala agar hasilnya akurat. Mereka juga berencana menambahkan fitur pelaporan warga agar data semakin lengkap dan tersebar merata.", "ekor": "Kehadiran aplikasi semacam ini dinilai penting mengingat minimnya informasi kualitas udara yang mudah diakses masyarakat selama ini. Beberapa dinas kesehatan daerah menyatakan tertarik menjalin kerja sama demi memperluas jangkauan sensor pemantauan. Startup ini berharap aplikasi mereka bisa menjadi rujukan utama warga saat musim kabut asap tiba setiap tahun. Rencana pengembangan berikutnya mencakup versi bahasa daerah agar lebih mudah dipahami masyarakat luas."}'::json,
     NOW() - interval '3 day'),

    ((SELECT id_user FROM users WHERE email = 'SayaAkanLawan@solo.com'),
     'Tren AI Generative Meramaikan Linimasa TikTok',
     'Konten hasil AI generative menjadi tren baru di kalangan kreator TikTok.',
     '{"kepala": "Semakin banyak kreator konten di Indonesia memanfaatkan teknologi AI generative untuk membuat video singkat yang kemudian viral di TikTok. Tren ini ditandai dengan menjamurnya video animasi, filter wajah, hingga narasi suara yang seluruhnya dihasilkan oleh kecerdasan buatan. Beberapa kreator mengaku proses pembuatan konten menjadi jauh lebih cepat dibanding metode produksi konvensional. Fenomena ini turut mendorong munculnya berbagai aplikasi dan alat bantu AI baru yang khusus menyasar kreator konten pemula.", "tubuh": "Sejumlah video bertema AI generative bahkan berhasil menembus jutaan penonton hanya dalam hitungan hari sejak diunggah. Para kreator menyebut algoritma TikTok cenderung mendorong konten dengan visual unik dan belum umum ditemui sebelumnya. Di sisi lain, muncul pula perdebatan soal orisinalitas karya serta potensi penyalahgunaan wajah dan suara orang lain tanpa izin. Beberapa platform mulai menambahkan label khusus untuk menandai konten yang dihasilkan sepenuhnya oleh AI.", "ekor": "Fenomena AI generative di media sosial ini mencerminkan bagaimana teknologi kecerdasan buatan semakin merasuk ke kehidupan sehari-hari masyarakat. Pengamat media sosial menilai tren ini akan terus berkembang seiring makin mudahnya akses terhadap alat AI generative. Namun mereka juga mengingatkan pentingnya literasi digital agar masyarakat tidak mudah tertipu oleh konten yang tampak nyata namun sebenarnya rekayasa. Ke depan, regulasi terkait konten hasil AI di media sosial diperkirakan akan semakin diperketat."}'::json,
     NOW() - interval '4 day'),

    ((SELECT id_user FROM users WHERE email = 'RaraKirana@solo.com'),
     'Kendaraan Listrik Mulai Diminati untuk Kurangi Polusi Asap',
     'Peralihan ke kendaraan listrik meningkat seiring memburuknya kualitas udara akibat karhutla.',
     '{"img": null, "kepala": "Minat masyarakat terhadap kendaraan listrik mulai meningkat seiring memburuknya kualitas udara akibat kebakaran hutan dan lahan di sejumlah daerah. Beberapa diler kendaraan listrik melaporkan lonjakan permintaan dalam beberapa bulan terakhir, khususnya dari kalangan perkotaan. Konsumen menyebut alasan utama beralih ke kendaraan listrik adalah kekhawatiran terhadap dampak emisi kendaraan konvensional terhadap kualitas udara. Pemerintah daerah turut mendorong tren ini lewat berbagai insentif pajak bagi pembeli kendaraan listrik.", "tubuh": "Selain insentif pajak, sejumlah pemerintah kota juga mulai menambah fasilitas stasiun pengisian daya di area publik. Produsen otomotif pun berlomba menghadirkan model kendaraan listrik dengan harga yang lebih terjangkau untuk pasar domestik. Beberapa komunitas pengguna kendaraan listrik aktif mengedukasi masyarakat lewat konten media sosial mengenai efisiensi biaya penggunaan jangka panjang. Meski demikian, keterbatasan infrastruktur pengisian daya di luar kota besar masih menjadi kendala utama adopsi kendaraan listrik secara merata.", "ekor": "Tren peralihan ke kendaraan listrik ini dinilai sejalan dengan target pemerintah dalam menekan emisi karbon nasional. Pengamat transportasi menyebut momentum kabut asap tahun ini justru mempercepat kesadaran masyarakat akan pentingnya kendaraan ramah lingkungan. Namun mereka mengingatkan pemerintah perlu memastikan ketersediaan listrik yang bersumber dari energi terbarukan agar manfaatnya benar-benar maksimal. Ke depan, kolaborasi antara pemerintah, produsen, dan masyarakat dinilai krusial untuk mempercepat transisi ini."}'::json,
     NOW() - interval '5 day'),

    ((SELECT id_user FROM users WHERE email = 'DimasPrasetyo@solo.com'),
     'Wisata Kuliner Solo Makin Diminati Wisatawan',
     'Warung legendaris hingga kafe kekinian di Solo ramai dikunjungi wisatawan akhir pekan ini.',
     '{"kepala": "Wisata kuliner di Kota Solo kembali menjadi daya tarik utama bagi wisatawan domestik yang berkunjung akhir pekan ini. Sejumlah warung legendaris hingga kafe kekinian ramai dikunjungi pengunjung dari berbagai kota. Dinas pariwisata setempat mencatat peningkatan jumlah kunjungan dibanding periode yang sama tahun lalu. Beragam menu tradisional seperti nasi liwet dan tengkleng masih menjadi incaran utama para wisatawan.", "tubuh": "Selain kuliner tradisional, kawasan pecinan dan pasar malam Solo juga mulai ramai dengan jajanan kekinian hasil kreasi anak muda setempat. Beberapa pelaku usaha kuliner mengaku omzet mereka meningkat signifikan berkat promosi lewat media sosial dan ulasan wisatawan. Pemerintah kota turut menggelar festival kuliner tahunan untuk memperkenalkan lebih banyak kuliner khas Solo ke publik luas. Sejumlah pelaku UMKM kuliner berharap tren ini bisa terus berlanjut hingga musim liburan berikutnya.", "ekor": "Peningkatan wisata kuliner ini turut mendongkrak sektor ekonomi kreatif dan pariwisata lokal secara keseluruhan. Pengamat pariwisata menilai keberagaman kuliner menjadi salah satu daya tarik yang sulit ditiru daerah lain. Ke depan, pemerintah kota berencana memperluas kawasan wisata kuliner ke beberapa titik baru di pinggiran kota. Warga setempat berharap perkembangan ini tetap menjaga keaslian rasa dan tradisi kuliner khas Solo."}'::json,
     NOW() - interval '6 day'),

    ((SELECT id_user FROM users WHERE email = 'SayaAkanLawan@solo.com'),
     'Padel Jadi Olahraga Favorit Baru Gen-Z Jakarta',
     'Olahraga padel makin digemari kalangan muda di ibu kota.',
     '{"kepala": "Olahraga padel semakin digemari kalangan muda di Jakarta dalam beberapa bulan terakhir. Lapangan-lapangan padel baru bermunculan di berbagai sudut kota untuk memenuhi tingginya permintaan. Banyak anak muda menganggap padel sebagai alternatif olahraga sosial yang menyenangkan sekaligus menyehatkan. Tren ini turut didorong oleh konten media sosial yang menampilkan keseruan bermain padel bersama teman.", "tubuh": "Sejumlah pengelola lapangan padel mengaku jadwal pemesanan kerap penuh terutama pada akhir pekan. Harga sewa lapangan yang dinilai masih terjangkau turut membuat olahraga ini mudah diakses berbagai kalangan. Komunitas padel juga mulai bermunculan dan rutin menggelar pertandingan persahabatan antar anggota. Beberapa merek olahraga bahkan mulai merilis lini produk khusus untuk menunjang kebutuhan pemain padel pemula.", "ekor": "Pertumbuhan popularitas padel ini dinilai sejalan dengan gaya hidup sehat yang semakin digemari generasi muda perkotaan. Pengamat gaya hidup menyebut padel berhasil menggabungkan unsur olahraga dan interaksi sosial dalam satu aktivitas. Beberapa federasi olahraga mulai melirik potensi padel untuk dikembangkan lebih serius di tingkat kompetisi nasional. Ke depan, diperkirakan jumlah lapangan dan komunitas padel akan terus bertambah di kota-kota besar lainnya."}'::json,
     NOW() - interval '7 day'),

    ((SELECT id_user FROM users WHERE email = 'RaraKirana@solo.com'),
     'Turnamen Padel Amatir Digelar di Solo',
     'Turnamen padel amatir pertama di Solo diikuti puluhan peserta.',
     '{"kepala": "Komunitas olahraga di Solo menggelar turnamen padel amatir pertama yang diikuti puluhan peserta dari berbagai kalangan usia. Turnamen ini digelar di salah satu lapangan padel baru yang belum lama beroperasi di pinggiran kota. Peserta terbagi dalam beberapa kategori mulai dari pemula hingga tingkat menengah. Panitia menyebut animo pendaftaran jauh melebihi ekspektasi awal mereka.", "tubuh": "Selama dua hari pelaksanaan, turnamen ini berlangsung meriah dengan dukungan penonton yang cukup ramai di pinggir lapangan. Beberapa peserta mengaku baru pertama kali mengikuti kompetisi resmi setelah beberapa bulan rutin berlatih bersama komunitas. Panitia turut menghadirkan pelatih tamu untuk memberikan sesi klinik singkat bagi peserta pemula. Hadiah yang diperebutkan berupa peralatan olahraga dan voucher sewa lapangan gratis selama sebulan.", "ekor": "Kesuksesan turnamen ini mendorong panitia untuk menjadikannya agenda rutin setiap beberapa bulan sekali. Komunitas padel Solo berharap ajang semacam ini bisa menjadi wadah regenerasi pemain sekaligus mempererat silaturahmi antar anggota. Beberapa sponsor lokal juga menyatakan ketertarikan untuk mendukung penyelenggaraan turnamen berikutnya. Ke depan, panitia menargetkan turnamen dengan skala lebih besar yang melibatkan peserta dari luar kota."}'::json,
     NOW() - interval '8 day'),

    ((SELECT id_user FROM users WHERE email = 'DimasPrasetyo@solo.com'),
     'Atlet Nasional Ikut Kampanye SafeBumiKita Lewat Lari Amal',
     'Sejumlah atlet nasional turun langsung dalam kegiatan lari amal.',
     '{"kepala": "Sejumlah atlet nasional turut ambil bagian dalam kegiatan lari amal yang digelar sebagai bagian dari kampanye pelestarian lingkungan bertajuk SafeBumiKita. Acara ini diikuti oleh ribuan peserta umum yang berlari sejauh beberapa kilometer di pusat kota. Hasil dari pendaftaran peserta rencananya akan disumbangkan untuk program penghijauan dan restorasi lahan gambut. Kehadiran atlet nasional turut menarik perhatian publik terhadap isu lingkungan yang diangkat dalam acara tersebut.", "tubuh": "Beberapa atlet yang hadir menyempatkan diri berbincang langsung dengan peserta serta membagikan semangat gaya hidup sehat dan peduli lingkungan. Panitia turut menyediakan area edukasi mengenai dampak kebakaran hutan dan cara sederhana masyarakat bisa berkontribusi menjaga lingkungan. Acara ini juga dimeriahkan dengan penampilan musik dan bazar produk ramah lingkungan dari berbagai komunitas. Dana yang terkumpul dari acara ini disebut akan disalurkan lewat lembaga lingkungan mitra kampanye.", "ekor": "Kegiatan semacam ini dinilai efektif menggabungkan unsur olahraga dengan kampanye sosial yang lebih luas jangkauannya. Beberapa peserta mengaku terdorong untuk lebih peduli terhadap isu lingkungan setelah mengikuti acara ini. Panitia berharap kegiatan lari amal seperti ini bisa digelar secara rutin di berbagai kota besar lainnya. Dukungan dari kalangan atlet nasional dinilai turut memperkuat pesan kampanye kepada masyarakat luas."}'::json,
     NOW() - interval '9 day'),

    ((SELECT id_user FROM users WHERE email = 'SayaAkanLawan@solo.com'),
     'Video Lucu Pemain Bola Viral di TikTok',
     'Sebuah video insiden lucu di lapangan bola jadi viral di TikTok.',
     '{"kepala": "Sebuah video momen kocak seorang pemain bola amatir menjadi viral dan ramai dibagikan ulang di platform TikTok. Video berdurasi singkat itu memperlihatkan insiden lucu saat pemain tersebut gagal mengontrol bola di depan gawang kosong. Dalam waktu singkat, video ini ditonton jutaan kali dan memicu berbagai reaksi lucu dari warganet. Beberapa akun olahraga besar turut membagikan ulang video tersebut di halaman media sosial mereka.", "tubuh": "Pemain yang menjadi sorotan mengaku awalnya tidak menyangka momen tersebut akan menjadi viral hingga seluas ini. Ia justru menanggapi santai dan ikut membuat konten lanjutan bersama rekan-rekan setimnya di media sosial. Beberapa brand olahraga bahkan menghubunginya untuk kerja sama konten promosi ringan. Fenomena video olahraga yang viral karena momen kocak seperti ini disebut kerap terjadi di platform TikTok.", "ekor": "Pengamat media sosial menyebut konten olahraga yang menghibur cenderung lebih mudah viral dibanding konten serius sekalipun. Fenomena ini turut mendorong banyak komunitas olahraga amatir untuk lebih aktif mendokumentasikan pertandingan mereka. Beberapa pihak menilai tren semacam ini justru membantu mempromosikan olahraga di kalangan masyarakat luas. Ke depan, konten olahraga yang menghibur diperkirakan akan semakin banyak bermunculan di berbagai platform media sosial."}'::json,
     NOW() - interval '10 day'),

    ((SELECT id_user FROM users WHERE email = 'RaraKirana@solo.com'),
     'Meme Kebakaran Hutan Ramai di Media Sosial, Ini Faktanya',
     'Sejumlah meme soal karhutla beredar luas, ini klarifikasi faktanya.',
     '{"kepala": "Berbagai meme terkait kebakaran hutan dan lahan ramai beredar di media sosial dalam beberapa pekan terakhir. Sebagian besar meme tersebut menyindir lambannya penanganan kebakaran serta dampak asap yang dirasakan masyarakat. Meski dibuat dengan nada humor, sebagian isi meme tersebut mengandung informasi yang perlu diklarifikasi kebenarannya. Sejumlah akun resmi pemerintah pun turun tangan memberikan penjelasan atas beberapa klaim yang beredar.", "tubuh": "Salah satu klaim yang banyak dipertanyakan adalah soal luas lahan terbakar yang disebut jauh lebih besar dari data resmi pemerintah. Tim humas kementerian terkait menegaskan data resmi selalu diperbarui berkala dan dapat diakses publik melalui kanal resmi. Fenomena meme semacam ini dinilai menjadi cara masyarakat menyalurkan kekesalan terhadap penanganan karhutla yang berulang setiap tahun. Beberapa pengamat media sosial menyebut humor kerap menjadi katup pelampiasan warganet terhadap isu yang dianggap tak kunjung tuntas.", "ekor": "Fenomena ini menunjukkan bagaimana isu lingkungan yang serius bisa dikemas ulang menjadi konten hiburan oleh warganet. Di sisi lain, penyebaran informasi yang tidak akurat lewat meme berpotensi menimbulkan kesalahpahaman di masyarakat luas. Pihak berwenang mengimbau masyarakat untuk selalu memeriksa kebenaran informasi sebelum menyebarkannya lebih jauh. Ke depan, edukasi literasi digital dinilai penting agar konten humor tidak menjadi sumber disinformasi."}'::json,
     NOW() - interval '11 day'),

    ((SELECT id_user FROM users WHERE email = 'DimasPrasetyo@solo.com'),
     'Drama Korea Terbaru Jadi Bahan Meme di TikTok',
     'Adegan-adegan drama Korea terbaru banyak dijadikan bahan meme.',
     '{"kepala": "Beberapa adegan dari drama Korea yang baru saja tayang ramai dijadikan bahan meme oleh warganet di TikTok. Adegan dramatis maupun dialog unik dari serial tersebut diolah ulang menjadi berbagai konten lucu dan relatable. Tren ini muncul hanya beberapa hari setelah episode perdana drama tersebut tayang di platform streaming. Sejumlah akun penggemar drama Korea turut aktif membuat kompilasi meme dari adegan-adegan populer tersebut.", "tubuh": "Beberapa meme bahkan berhasil menembus halaman rekomendasi TikTok dan ditonton jutaan kali dalam waktu singkat. Para penggemar menyebut fenomena ini menjadi cara baru menikmati drama sambil berinteraksi dengan sesama penonton di media sosial. Aktor dan aktris yang membintangi drama tersebut turut mendapat lonjakan pengikut di media sosial pribadi mereka. Platform streaming yang menayangkan drama tersebut juga memanfaatkan momentum ini untuk promosi tambahan.", "ekor": "Fenomena meme drama Korea semacam ini bukan pertama kali terjadi dan kerap muncul setiap ada judul baru yang populer. Pengamat budaya pop menyebut interaksi semacam ini memperkuat keterlibatan penonton terhadap suatu tayangan. Tren ini juga dinilai turut mendongkrak rating dan jumlah penonton drama tersebut di platform streaming. Ke depan, kolaborasi antara rumah produksi dan kreator konten diperkirakan akan semakin sering dilakukan."}'::json,
     NOW() - interval '12 day'),

    ((SELECT id_user FROM users WHERE email = 'SayaAkanLawan@solo.com'),
     'Konser Amal Peduli Bumi Digelar Akhir Pekan Ini',
     'Konser amal ini mengajak masyarakat lebih peduli pada lingkungan.',
     '{"kepala": "Sejumlah musisi tanah air akan tampil dalam konser amal yang digelar akhir pekan ini untuk mendukung program pelestarian lingkungan. Seluruh hasil penjualan tiket konser ini rencananya akan disumbangkan untuk mendukung upaya restorasi hutan dan lahan gambut. Konser ini digagas oleh sejumlah komunitas musik yang peduli terhadap isu lingkungan di Indonesia. Panitia menyebut tiket konser sudah terjual habis beberapa hari sebelum acara berlangsung.", "tubuh": "Selain penampilan musik, acara ini juga akan diisi dengan sesi diskusi singkat mengenai isu lingkungan bersama beberapa aktivis. Panitia turut menyediakan booth edukasi mengenai cara sederhana mengurangi jejak karbon dalam kehidupan sehari-hari. Beberapa musisi yang tampil menyatakan dukungan penuh terhadap kampanye lingkungan yang diusung dalam konser ini. Dana yang terkumpul akan disalurkan melalui lembaga lingkungan yang telah memiliki rekam jejak jelas.", "ekor": "Konser amal semacam ini dinilai menjadi salah satu cara efektif menggabungkan hiburan dengan kepedulian sosial. Penyelenggara berharap acara ini bisa menjadi agenda tahunan yang terus mendukung program pelestarian lingkungan. Beberapa penonton mengaku tertarik ikut serta karena selain menikmati musik juga bisa berkontribusi langsung terhadap isu lingkungan. Ke depan, semakin banyak musisi diharapkan turut ambil bagian dalam gerakan serupa."}'::json,
     NOW() - interval '13 day'),

    ((SELECT id_user FROM users WHERE email = 'RaraKirana@solo.com'),
     'Selebriti Ramai-Ramai Posting Dukungan Demo 27 Agustus',
     'Banyak figur publik ikut menyuarakan dukungan lewat media sosial.',
     '{"kepala": "Sejumlah figur publik dan selebriti tanah air ramai-ramai memberikan dukungan terhadap aksi demonstrasi yang berlangsung pada 27 Agustus lalu. Dukungan tersebut disampaikan lewat unggahan foto maupun video singkat di berbagai platform media sosial pribadi mereka. Sebagian besar unggahan berisi ajakan agar masyarakat menyuarakan aspirasi secara damai dan tertib. Fenomena ini turut memperluas perhatian publik terhadap isu yang diangkat dalam aksi tersebut.", "tubuh": "Beberapa selebriti bahkan turut hadir langsung di lokasi aksi untuk menunjukkan solidaritas mereka terhadap tuntutan yang disuarakan. Kehadiran figur publik ini turut menarik perhatian media dan memperbesar liputan terhadap jalannya aksi demonstrasi. Sejumlah warganet menilai langkah para selebriti ini penting untuk mendorong lebih banyak masyarakat memahami isu yang sedang diperjuangkan. Namun ada pula yang mengkritik keterlibatan selebriti dianggap kurang memahami substansi isu secara mendalam.", "ekor": "Fenomena keterlibatan figur publik dalam isu sosial semacam ini bukan pertama kali terjadi di Indonesia. Pengamat media sosial menyebut dukungan selebriti kerap berpengaruh signifikan terhadap persepsi publik terhadap suatu isu. Beberapa pihak berharap keterlibatan ini bisa terus konsisten dan tidak sekadar tren sesaat di media sosial. Ke depan, peran figur publik dalam menyuarakan isu sosial diperkirakan akan semakin sering terjadi."}'::json,
     NOW() - interval '14 day'),

    ((SELECT id_user FROM users WHERE email = 'DimasPrasetyo@solo.com'),
     'Podcast Bahas Fenomena Meme Politik Jelang Demo 27',
     'Sebuah podcast mengulas bagaimana meme jadi alat komunikasi politik.',
     '{"kepala": "Sebuah episode podcast populer membahas bagaimana meme menjadi salah satu alat komunikasi politik jelang aksi demonstrasi 27 Agustus lalu. Dalam episode tersebut, para pembicara mengulas bagaimana meme mampu menyederhanakan isu politik yang kompleks menjadi konten yang mudah dipahami. Podcast ini turut menghadirkan pengamat media sosial dan praktisi komunikasi politik sebagai narasumber. Episode ini mendapat respons cukup besar dan menjadi trending di platform podcast dalam beberapa hari.", "tubuh": "Para narasumber menyebut meme politik kerap lebih efektif menjangkau generasi muda dibanding pemberitaan media konvensional. Namun mereka juga mengingatkan potensi meme untuk menyebarkan informasi yang keliru apabila tidak disertai konteks yang jelas. Diskusi dalam podcast ini turut menyinggung bagaimana tim komunikasi berbagai pihak mulai memanfaatkan meme sebagai strategi kampanye. Beberapa pendengar podcast turut berbagi pengalaman mereka terpapar meme politik menjelang aksi demonstrasi tersebut.", "ekor": "Fenomena meme politik ini dinilai mencerminkan pergeseran cara masyarakat mengonsumsi dan menyuarakan isu publik saat ini. Pengamat komunikasi menyebut tren ini kemungkinan akan terus berkembang seiring makin dekatnya berbagai agenda politik nasional. Mereka mendorong masyarakat untuk tetap kritis dan tidak hanya mengandalkan meme sebagai sumber informasi utama. Podcast ini berencana membahas isu serupa secara lebih mendalam pada episode-episode mendatang."}'::json,
     NOW() - interval '15 day'),

    ((SELECT id_user FROM users WHERE email = 'SayaAkanLawan@solo.com'),
     'Persiapan Pilkada Daerah Mulai Ramai Dibahas Warganet',
     'Nama-nama bakal calon kepala daerah menjadi topik hangat di media sosial.',
     '{"kepala": "Perbincangan mengenai persiapan pemilihan kepala daerah mulai ramai dibahas warganet di berbagai platform media sosial. Sejumlah nama bakal calon yang beredar menjadi topik hangat perbincangan dalam beberapa hari terakhir. Warganet aktif membagikan pendapat mereka mengenai kriteria pemimpin daerah yang dianggap ideal untuk periode mendatang. Diskusi ini turut diramaikan oleh berbagai konten analisis politik dari akun-akun pengamat independen.", "tubuh": "Beberapa partai politik daerah dilaporkan mulai melakukan penjajakan komunikasi dengan sejumlah tokoh publik menjelang pendaftaran resmi calon kepala daerah. Komisi pemilihan setempat juga mulai menyosialisasikan tahapan dan jadwal pelaksanaan pilkada kepada masyarakat luas. Sejumlah lembaga survei turut merilis hasil jajak pendapat awal mengenai elektabilitas beberapa nama yang santer disebut akan maju. Warganet pun tak segan mengkritisi rekam jejak para bakal calon lewat berbagai unggahan di media sosial.", "ekor": "Dinamika perbincangan pilkada di media sosial dinilai menjadi indikator awal antusiasme masyarakat terhadap kontestasi politik daerah. Pengamat politik menyebut partisipasi warganet dalam mengawal proses ini penting untuk mendorong transparansi penyelenggaraan pilkada. Mereka juga mengingatkan masyarakat untuk tetap kritis terhadap informasi yang beredar menjelang masa kampanye nanti. Tahapan resmi pilkada sendiri dijadwalkan mulai berlangsung dalam beberapa bulan mendatang."}'::json,
     NOW() - interval '16 day'),

    ((SELECT id_user FROM users WHERE email = 'RaraKirana@solo.com'),
     'Latihan Fisik Relawan Pemadam Kebakaran Hutan',
     'Relawan menjalani latihan fisik intensif sebelum diterjunkan ke lapangan.',
     '{"kepala": "Sebelum diterjunkan ke lokasi kebakaran, para relawan pemadam menjalani latihan fisik dan simulasi pemadaman selama beberapa hari berturut-turut. Latihan ini mencakup ketahanan fisik, teknik evakuasi, hingga penggunaan alat pelindung diri saat menghadapi asap tebal. Pelatih yang dilibatkan berasal dari petugas pemadam kebakaran berpengalaman serta tenaga medis lapangan. Program latihan ini digelar rutin setiap menjelang musim kemarau tiba di wilayah rawan karhutla.", "tubuh": "Selama latihan, relawan juga dibekali pengetahuan mengenai pertolongan pertama terhadap gangguan pernapasan akibat paparan asap dalam waktu lama. Tenaga medis menekankan pentingnya menjaga kondisi fisik prima mengingat kondisi lapangan yang berat dan minim akses air bersih. Beberapa relawan mengaku latihan ini membantu mereka lebih percaya diri saat harus bertugas di lokasi kebakaran sesungguhnya. Panitia turut menyediakan pemeriksaan kesehatan dasar sebelum dan sesudah masa penugasan relawan di lapangan.", "ekor": "Kesiapan fisik dan mental relawan dinilai menjadi faktor penting dalam efektivitas penanganan kebakaran hutan dan lahan setiap tahunnya. Pihak penyelenggara berharap program latihan semacam ini bisa terus ditingkatkan kualitasnya seiring bertambahnya jumlah relawan setiap tahun. Dukungan logistik dan peralatan yang memadai juga dinilai krusial untuk menunjang keselamatan para relawan di lapangan. Ke depan, program ini direncanakan akan melibatkan lebih banyak tenaga medis profesional sebagai pendamping."}'::json,
     NOW() - interval '17 day'),

    ((SELECT id_user FROM users WHERE email = 'DimasPrasetyo@solo.com'),
     'Kualitas Udara Buruk, Warga Diimbau Pakai Masker',
     'Dinas kesehatan imbau warga terdampak kabut asap untuk memakai masker.',
     '{"kepala": "Dinas kesehatan di sejumlah daerah terdampak kabut asap mengimbau warga untuk selalu menggunakan masker saat beraktivitas di luar ruangan. Imbauan ini dikeluarkan menyusul memburuknya indeks kualitas udara akibat kebakaran hutan dan lahan yang masih berlangsung. Sejumlah puskesmas melaporkan peningkatan jumlah pasien dengan keluhan gangguan pernapasan dalam beberapa pekan terakhir. Kelompok rentan seperti anak-anak, lansia, dan ibu hamil diminta lebih membatasi aktivitas di luar rumah.", "tubuh": "Selain imbauan penggunaan masker, dinas kesehatan juga membagikan masker gratis di beberapa titik keramaian dan fasilitas kesehatan setempat. Warga diimbau untuk memperbanyak konsumsi air putih serta menjaga daya tahan tubuh selama musim kabut asap berlangsung. Beberapa sekolah bahkan sempat menyesuaikan jam belajar untuk mengurangi paparan udara buruk terhadap anak-anak. Petugas kesehatan turut mengedukasi masyarakat mengenai gejala awal gangguan pernapasan yang perlu segera diperiksakan ke fasilitas kesehatan.", "ekor": "Kondisi kualitas udara yang memburuk ini kembali menjadi pengingat dampak jangka panjang kebakaran hutan terhadap kesehatan masyarakat. Pihak berwenang berharap penanganan sumber kebakaran bisa segera dituntaskan agar kualitas udara kembali membaik. Warga diminta untuk terus memantau informasi indeks kualitas udara resmi sebelum beraktivitas di luar ruangan. Dinas kesehatan menegaskan kesiapan fasilitas kesehatan untuk menangani lonjakan pasien apabila kondisi terus memburuk."}'::json,
     NOW() - interval '18 day'),

    ((SELECT id_user FROM users WHERE email = 'SayaAkanLawan@solo.com'),
     'Sekolah di Kalimantan Terapkan Belajar Daring Akibat Kabut Asap',
     'Sejumlah sekolah alihkan pembelajaran ke daring demi lindungi kesehatan siswa.',
     '{"kepala": "Sejumlah sekolah di beberapa daerah Kalimantan terpaksa menerapkan sistem belajar daring menyusul memburuknya kualitas udara akibat kabut asap. Kebijakan ini diambil demi melindungi kesehatan siswa dari risiko paparan asap dalam waktu lama di lingkungan sekolah. Dinas pendidikan setempat menegaskan kebijakan ini bersifat sementara hingga kondisi udara kembali membaik. Sejumlah orang tua siswa menyambut baik langkah ini meski mengaku perlu penyesuaian dalam mendampingi anak belajar dari rumah.", "tubuh": "Guru-guru di sekolah terdampak mulai menyiapkan materi pembelajaran daring melalui berbagai platform yang sebelumnya sudah pernah digunakan. Beberapa sekolah yang belum memiliki fasilitas memadai mendapat bantuan perangkat dari pemerintah daerah setempat. Dinas pendidikan turut memantau efektivitas pembelajaran daring ini melalui laporan berkala dari masing-masing sekolah. Sejumlah siswa mengaku sempat kesulitan mengikuti pelajaran daring akibat keterbatasan akses internet di beberapa wilayah pinggiran.", "ekor": "Kebijakan belajar daring akibat kabut asap ini bukan pertama kali diterapkan dan kerap terulang setiap musim kemarau panjang tiba. Pengamat pendidikan menilai perlu ada solusi jangka panjang agar proses belajar mengajar tidak terus terganggu setiap tahunnya. Mereka mendorong pemerintah untuk mempercepat penanganan sumber kebakaran demi menjaga keberlangsungan pendidikan di daerah terdampak. Dinas pendidikan menyatakan akan mengevaluasi kebijakan ini secara berkala sesuai perkembangan kondisi kualitas udara."}'::json,
     NOW() - interval '19 day'),

    ((SELECT id_user FROM users WHERE email = 'RaraKirana@solo.com'),
     'IHSG Bergerak Fluktuatif Jelang Rilis Data Ekonomi',
     'Pelaku pasar menahan diri sembari menunggu rilis sejumlah data ekonomi penting.',
     '{"kepala": "Indeks Harga Saham Gabungan bergerak fluktuatif dalam beberapa hari perdagangan terakhir menjelang rilis sejumlah data ekonomi penting. Para pelaku pasar tampak menahan diri melakukan transaksi besar sembari menunggu kepastian arah kebijakan moneter selanjutnya. Sejumlah analis menyebut sentimen global turut memengaruhi pergerakan indeks di tengah ketidakpastian ekonomi dunia. Beberapa sektor saham unggulan tercatat mengalami tekanan meski beberapa sektor lain justru menguat.", "tubuh": "Analis pasar modal menyebut investor perlu mencermati data inflasi dan suku bunga acuan yang akan dirilis dalam waktu dekat. Volume perdagangan tercatat relatif moderat dibanding pekan sebelumnya seiring sikap wait and see banyak investor institusi. Beberapa saham berbasis komoditas justru mencatatkan penguatan signifikan seiring naiknya harga komoditas global. Investor ritel disarankan untuk tetap berhati-hati dan tidak terburu-buru mengambil keputusan investasi besar dalam kondisi pasar yang belum stabil.", "ekor": "Pergerakan indeks yang fluktuatif ini dinilai wajar mengingat kondisi pasar global yang masih dibayangi berbagai ketidakpastian. Para analis memperkirakan arah indeks akan lebih jelas begitu data ekonomi resmi dirilis dalam beberapa hari ke depan. Investor diimbau untuk terus memantau perkembangan berita ekonomi terkini sebelum mengambil keputusan investasi. Otoritas bursa menegaskan kesiapan mereka mengawasi jalannya perdagangan agar tetap berlangsung tertib dan transparan."}'::json,
     NOW() - interval '20 day');

INSERT INTO ar_category (article_id, category_id)
SELECT a.id_article, c.id_category
FROM (VALUES
    ('AI Mulai Digunakan untuk Pantau Karhutla di Kalimantan', 'Teknologi'),
    ('AI Mulai Digunakan untuk Pantau Karhutla di Kalimantan', 'Lingkungan'),
    ('Robot Canggih Bantu Petugas Padamkan Api Hutan', 'Teknologi'),
    ('Robot Canggih Bantu Petugas Padamkan Api Hutan', 'Lingkungan'),
    ('Startup Lokal Luncurkan Aplikasi Pelacak Kualitas Udara', 'Teknologi'),
    ('Startup Lokal Luncurkan Aplikasi Pelacak Kualitas Udara', 'Lingkungan'),
    ('Tren AI Generative Meramaikan Linimasa TikTok', 'Teknologi'),
    ('Tren AI Generative Meramaikan Linimasa TikTok', 'Hiburan'),
    ('Kendaraan Listrik Mulai Diminati untuk Kurangi Polusi Asap', 'Otomotif'),
    ('Kendaraan Listrik Mulai Diminati untuk Kurangi Polusi Asap', 'Lingkungan'),
    ('Wisata Kuliner Solo Makin Diminati Wisatawan', 'Kuliner'),
    ('Wisata Kuliner Solo Makin Diminati Wisatawan', 'Ekonomi'),
    ('Padel Jadi Olahraga Favorit Baru Gen-Z Jakarta', 'Olahraga'),
    ('Turnamen Padel Amatir Digelar di Solo', 'Olahraga'),
    ('Atlet Nasional Ikut Kampanye SafeBumiKita Lewat Lari Amal', 'Olahraga'),
    ('Atlet Nasional Ikut Kampanye SafeBumiKita Lewat Lari Amal', 'Lingkungan'),
    ('Video Lucu Pemain Bola Viral di TikTok', 'Olahraga'),
    ('Video Lucu Pemain Bola Viral di TikTok', 'Hiburan'),
    ('Meme Kebakaran Hutan Ramai di Media Sosial, Ini Faktanya', 'Hiburan'),
    ('Meme Kebakaran Hutan Ramai di Media Sosial, Ini Faktanya', 'Lingkungan'),
    ('Drama Korea Terbaru Jadi Bahan Meme di TikTok', 'Hiburan'),
    ('Konser Amal Peduli Bumi Digelar Akhir Pekan Ini', 'Hiburan'),
    ('Konser Amal Peduli Bumi Digelar Akhir Pekan Ini', 'Lingkungan'),
    ('Selebriti Ramai-Ramai Posting Dukungan Demo 27 Agustus', 'Hiburan'),
    ('Selebriti Ramai-Ramai Posting Dukungan Demo 27 Agustus', 'Politik'),
    ('Podcast Bahas Fenomena Meme Politik Jelang Demo 27', 'Politik'),
    ('Podcast Bahas Fenomena Meme Politik Jelang Demo 27', 'Hiburan'),
    ('Persiapan Pilkada Daerah Mulai Ramai Dibahas Warganet', 'Politik'),
    ('Latihan Fisik Relawan Pemadam Kebakaran Hutan', 'Kesehatan'),
    ('Latihan Fisik Relawan Pemadam Kebakaran Hutan', 'Lingkungan'),
    ('Kualitas Udara Buruk, Warga Diimbau Pakai Masker', 'Kesehatan'),
    ('Kualitas Udara Buruk, Warga Diimbau Pakai Masker', 'Lingkungan'),
    ('Sekolah di Kalimantan Terapkan Belajar Daring Akibat Kabut Asap', 'Pendidikan'),
    ('Sekolah di Kalimantan Terapkan Belajar Daring Akibat Kabut Asap', 'Lingkungan'),
    ('IHSG Bergerak Fluktuatif Jelang Rilis Data Ekonomi', 'Ekonomi')
) AS mapping(title, category_type)
JOIN article a ON a.title = mapping.title
JOIN category c ON c.category_type = mapping.category_type;

INSERT INTO at_tag (article_id, tag_id)
SELECT a.id_article, t.id_tag
FROM (VALUES
    ('AI Mulai Digunakan untuk Pantau Karhutla di Kalimantan', '#Karhutla2026'),
    ('AI Mulai Digunakan untuk Pantau Karhutla di Kalimantan', '#AIBoom'),
    ('Robot Canggih Bantu Petugas Padamkan Api Hutan', '#Karhutla2026'),
    ('Startup Lokal Luncurkan Aplikasi Pelacak Kualitas Udara', '#StartupLokal'),
    ('Startup Lokal Luncurkan Aplikasi Pelacak Kualitas Udara', '#SafeBumiKita'),
    ('Startup Lokal Luncurkan Aplikasi Pelacak Kualitas Udara', '#Karhutla2026'),
    ('Tren AI Generative Meramaikan Linimasa TikTok', '#MemeTikTok'),
    ('Tren AI Generative Meramaikan Linimasa TikTok', '#AIBoom'),
    ('Kendaraan Listrik Mulai Diminati untuk Kurangi Polusi Asap', '#SafeBumiKita'),
    ('Kendaraan Listrik Mulai Diminati untuk Kurangi Polusi Asap', '#Karhutla2026'),
    ('Wisata Kuliner Solo Makin Diminati Wisatawan', '#WisataKuliner'),
    ('Padel Jadi Olahraga Favorit Baru Gen-Z Jakarta', '#PadelFun'),
    ('Turnamen Padel Amatir Digelar di Solo', '#PadelFun'),
    ('Atlet Nasional Ikut Kampanye SafeBumiKita Lewat Lari Amal', '#SafeBumiKita'),
    ('Video Lucu Pemain Bola Viral di TikTok', '#MemeTikTok'),
    ('Meme Kebakaran Hutan Ramai di Media Sosial, Ini Faktanya', '#Karhutla2026'),
    ('Meme Kebakaran Hutan Ramai di Media Sosial, Ini Faktanya', '#MemeTikTok'),
    ('Drama Korea Terbaru Jadi Bahan Meme di TikTok', '#MemeTikTok'),
    ('Konser Amal Peduli Bumi Digelar Akhir Pekan Ini', '#SafeBumiKita'),
    ('Selebriti Ramai-Ramai Posting Dukungan Demo 27 Agustus', '#Demo27'),
    ('Podcast Bahas Fenomena Meme Politik Jelang Demo 27', '#Demo27'),
    ('Podcast Bahas Fenomena Meme Politik Jelang Demo 27', '#MemeTikTok'),
    ('Persiapan Pilkada Daerah Mulai Ramai Dibahas Warganet', '#PilkadaUpdate'),
    ('Latihan Fisik Relawan Pemadam Kebakaran Hutan', '#Karhutla2026'),
    ('Kualitas Udara Buruk, Warga Diimbau Pakai Masker', '#Karhutla2026'),
    ('Kualitas Udara Buruk, Warga Diimbau Pakai Masker', '#SafeBumiKita'),
    ('Sekolah di Kalimantan Terapkan Belajar Daring Akibat Kabut Asap', '#Karhutla2026'),
    ('IHSG Bergerak Fluktuatif Jelang Rilis Data Ekonomi', '#IHSGHariIni')
) AS mapping(title, tag_name)
JOIN article a ON a.title = mapping.title
JOIN tag t ON t.tag_name = mapping.tag_name;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Terjadi kesalahan , transaksi digagalkan!';
        ROLLBACK;
END;
$$;