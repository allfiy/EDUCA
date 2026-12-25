SET NAMES utf8mb4;
START TRANSACTION;

INSERT IGNORE INTO mata_pelajaran (nama_mapel) VALUES
('PPKn'),
('Ekonomi'),
('Matematika Lanjut');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Hak dan Kewajiban Warga Negara serta Perlindungan dan Penegakan Hukum' FROM mata_pelajaran WHERE nama_mapel = 'PPKn';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Hak dan Kewajiban Warga Negara serta Perlindungan dan Penegakan Hukum', 'SUBMATERI 1. HAK DAN KEWAJIBAN WARGA NEGARA
Warga negara adalah orang yang secara hukum menjadi anggota suatu negara. Dalam kehidupan bernegara, setiap warga
negara memiliki hak yang harus dihormati dan kewajiban yang harus dilaksanakan.
Hak adalah sesuatu yang patut diterima atau diperoleh seseorang. Kewajiban adalah sesuatu yang harus dilakukan dengan
penuh tanggung jawab. Keduanya perlu dijalankan secara seimbang.
• Contoh hak: memperoleh pendidikan, mendapat perlindungan hukum, menyampaikan pendapat sesuai aturan, dan memperoleh
kesempatan yang sama.
• Contoh kewajiban: menaati hukum, menghormati hak orang lain, ikut serta dalam upaya pembelaan negara, serta membayar
pajak sesuai ketentuan.
• Dasar konstitusional: UUD NRI Tahun 1945, antara lain Pasal 27, 28A–28J, 30, dan 31.

SUBMATERI 2. PERLINDUNGAN DAN PENEGAKAN HUKUM
Perlindungan hukum adalah upaya memberikan jaminan terhadap hak seseorang agar tidak dilanggar. Penegakan hukum
adalah proses menjalankan aturan hukum secara adil oleh lembaga dan aparat yang berwenang.
Tujuannya mewujudkan ketertiban, kepastian, keadilan, dan perlindungan bagi masyarakat.
• Prinsip penting: semua orang memiliki kedudukan yang sama di hadapan hukum; proses hukum harus adil dan tidak diskriminatif.
• Lembaga terkait: kepolisian (penyelidikan/penyidikan), kejaksaan (penuntutan), pengadilan (memeriksa dan memutus perkara),
serta advokat (memberi bantuan hukum).
• Hambatan dapat berupa rendahnya kesadaran hukum, penyalahgunaan wewenang, diskriminasi, dan kurangnya akses bantuan
hukum.

Contoh penerapan
Ketika menyampaikan kritik kepada pemerintah, warga negara menggunakan hak berpendapat secara bertanggung jawab, tidak
menyebarkan fitnah, dan tetap menghormati hak orang lain.

Inti yang perlu diingat
Hak dan kewajiban harus dilaksanakan secara seimbang.
Pasal 27 ayat (1) UUD 1945 menegaskan persamaan kedudukan warga negara di dalam hukum dan pemerintahan.
Penegakan hukum harus menjunjung keadilan, kepastian, dan persamaan di hadapan hukum.

Catatan belajar: pahami konsep, dasar hukum, dan contoh penerapannya dalam kehidupan sehari-hari.', 'PPKn/PPKn_Materi_1_Hak_Kewajiban_dan_Penegakan_Hukum.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Demokrasi Pancasila serta Persatuan dalam Keberagaman' FROM mata_pelajaran WHERE nama_mapel = 'PPKn';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Demokrasi Pancasila serta Persatuan dalam Keberagaman', 'SUBMATERI 1. DEMOKRASI PANCASILA
Demokrasi adalah sistem pemerintahan yang menempatkan rakyat sebagai pemegang kedaulatan. Demokrasi Pancasila
merupakan demokrasi yang berlandaskan nilai-nilai Pancasila dan UUD NRI Tahun 1945.
Demokrasi tidak hanya berarti pemungutan suara, tetapi juga menghormati hak, menjalankan tanggung jawab, bermusyawarah,
dan menaati aturan.
• Nilai utama: ketuhanan, kemanusiaan, persatuan, musyawarah/perwakilan, dan keadilan sosial.
• Prinsip pelaksanaan: kedaulatan rakyat, negara hukum, pemilu yang langsung, umum, bebas, rahasia, jujur, dan adil, serta
perlindungan HAM.
• Contoh: pemilihan umum, musyawarah kelas, menyampaikan pendapat dengan santun, dan menerima keputusan yang dibuat
sesuai aturan.

SUBMATERI 2. PERSATUAN DALAM KEBERAGAMAN
Indonesia memiliki keberagaman suku, agama, ras, budaya, bahasa, dan adat istiadat. Keberagaman merupakan kekayaan
bangsa yang perlu dijaga melalui sikap saling menghormati.
Persatuan bukan berarti menghilangkan perbedaan, melainkan membangun kehidupan bersama dengan tetap menghargai
identitas dan hak setiap orang.
• Landasan penting: semboyan Bhinneka Tunggal Ika, Pancasila, dan bentuk Negara Kesatuan Republik Indonesia (NKRI).
• Sikap pendukung persatuan: toleransi, gotong royong, dialog, menghargai pendapat, tidak melakukan diskriminasi, dan
mengutamakan kepentingan bersama.
• Ancaman persatuan dapat muncul dari intoleransi, ujaran kebencian, berita bohong, konflik sosial, dan sikap mengutamakan
kelompok sendiri secara berlebihan.

Contoh penerapan
Dalam diskusi kelompok yang anggotanya memiliki pendapat berbeda, setiap orang diberi kesempatan berbicara. Kelompok
mencari keputusan melalui musyawarah dan tidak merendahkan pendapat minoritas.

Inti yang perlu diingat
Demokrasi Pancasila mengutamakan kedaulatan rakyat berdasarkan Pancasila dan konstitusi.
Musyawarah dan penghormatan terhadap hak orang lain merupakan bagian penting kehidupan demokratis.
Bhinneka Tunggal Ika mengajarkan persatuan tanpa menghapus keberagaman.

Catatan belajar: pahami konsep, dasar hukum, dan contoh penerapannya dalam kehidupan sehari-hari.', 'PPKn/PPKn_Materi_2_Demokrasi_Pancasila_dan_Persatuan.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Bahasa Indonesia Tingkat Lanjut: Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'Bahasa Indonesia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Bahasa Indonesia Tingkat Lanjut: Materi Lengkap', '1. Teks Akademik dan Informasi
2. Logika dan Argumentasi
3. Kebahasaan Lanjut
4. Karya Sastra

1. Teks Akademik dan Informasi

Ciri dan ragam
Versi lanjut juga menguji membaca, tetapi bacaannya lebih kompleks: teks
akademik, prosa, puisi, drama, dan sastra Melayu klasik. Ragam ilmiah bersifat
baku, objektif, lugas, logis, dan didukung rujukan.

Teks | Isi pokok
Artikel ilmiah | Abstrak, pendahuluan, metode, hasil, pembahasan, simpulan, daftar pustaka
Esai | Tesis pribadi yang dibangun lewat argumen dan gaya penulis
Kritik sastra | Deskripsi, analisis, tafsiran, penilaian karya dengan alasan
Proposal | Masalah, tujuan, metode, jadwal, anggaran
Makalah | Pendahuluan, pembahasan, penutup

Kritik menilai karya secara lebih objektif dengan dasar teori; esai membahas
masalah dari pandangan pribadi penulis.

Membaca artikel ilmiah
Hasil memuat data; pembahasan menafsirkan data; simpulan menjawab tujuan.
Keterbatasan penelitian menentukan seberapa luas hasil boleh digeneralisasi.

Kalimat tanggapan

Fungsi | Contoh kalimat
Tanggapan | Temuan itu sejalan dengan data pada tabel, tetapi jumlah respondennya terbatas.
Kritik | Simpulan belum kuat karena tidak menyebutkan cara pemilihan sampel.
Usulan | Penelitian berikutnya sebaiknya melibatkan sekolah di luar kota.
Pemecahan masalah | Jadwal kunjungan dapat dibagi per kelas agar antrean berkurang.

Tanggapan yang baik menyasar gagasan, menyebut alasan, santun, dan
menawarkan jalan keluar.

Alih informasi: grafik dan uraian
Uraian dari grafik: Pengunjung perpustakaan meningkat dari 42 ribu orang pada
2021 menjadi 61 ribu orang pada 2024, atau bertambah 19 ribu orang (sekitar
45%). Pada 2025 jumlahnya turun menjadi 58 ribu, tetapi masih di atas angka
2023.
• Pilih data penting, bukan semua angka. Sebut satuan dan periode.
• Gunakan kata kerja yang tepat: meningkat, menurun, stabil, berfluktuasi.
• Bedakan kenaikan absolut (19 ribu) dari kenaikan relatif (45%).
Sebaliknya, uraian menjadi tabel dilakukan dengan menetapkan kategori, satuan,
dan urutan waktu.

2. Logika dan Argumentasi

Bangun argumen
Penalaran | Penjelasan
Deduktif | Dari umum ke khusus. Semua anggota wajib lapor; Dini anggota;
Dini wajib lapor
Generalisasi | Dari contoh yang cukup menuju pernyataan umum
Analogi | Menyamakan dua hal yang mirip pada segi penting
Sebab-akibat | Menunjukkan mekanisme, bukan sekadar kejadian berurutan

Sesat pikir

Sesat pikir | Contoh
Generalisasi tergesa | Dua bus terlambat, jadi semua bus tidak dapat diandalkan
Ad hominem | Usulnya buruk karena nilainya rendah
Dilema palsu | Dukung aturan ini atau kamu tidak cinta sekolah
Orang-orangan sawah | Mengubah pendapat lawan agar mudah diserang
Post hoc | Setelah cat diganti, nilai naik; jadi cat menaikkan nilai
Berputar-putar | Buku itu bagus karena mutunya baik
Otoritas keliru | Obat ini ampuh karena dipakai artis

Evaluasi antarteks
Periksa kesamaan topik, perbedaan data, waktu penerbitan, tujuan penulis, dan
kelompok yang tidak terwakili. Jika dua teks bertentangan, bandingkan metode
dan sumbernya sebelum memilih.

Kohesi dan koherensi
Kohesi adalah keterkaitan bentuk; koherensi adalah keterkaitan makna.

Alat kohesi | Contoh
Referensi | Rina membawa peta. Ia membukanya.
Substitusi | Ada dua tas. Saya memilih yang biru.
Elipsis | Ayah membeli roti, ibu (membeli) teh.
Konjungsi | Hujan deras; oleh karena itu, lomba ditunda.
Repetisi | Air itu keruh. Air keruh membawa lumpur.
Sinonim/hiponim | Ia memelihara burung. Kenari itu rajin berkicau.

Teks dapat kohesif tetapi tidak koheren, misalnya kalimat-kalimat yang memakai
kata hubung namun topiknya melompat.

3. Kebahasaan Lanjut

Afiks dan makna

Afiks | Makna gramatikal | Contoh
me- | Melakukan, menjadi, menuju | menulis, membatu, melaut
ber- | Memiliki, memakai, melakukan | berilmu, bersepatu, bekerja
ter- | Tidak sengaja, paling, sudah di-, sanggup | terbawa, terbaik, tertutup, terangkat
pe- | Pelaku, alat, sifat | penulis, penggaris, pemalu
pe-an / per-an | Proses / hal, hasil | penulisan / pertemuan
ke-an | Hal, terkena, terlalu | keadilan, kehujanan, kebesaran
-kan / -i | Kausatif, untuk orang lain / lokatif, berulang | membelikan / menanami, memukuli

Peluluhan: fonem k, p, t, s luluh setelah me-/pe- (memukul, menyapu), tetapi
gugus konsonan tidak luluh (memproses, mengkritik). Bentuk baku: memengaruhi,
mengubah, mencolok.

Frasa, klausa, kalimat
• Frasa tidak memiliki predikat: rumah besar itu (nominal), sangat cepat
(adjektival), di halaman (preposisional).
• Frasa endosentris memiliki inti (siswa baru); eksosentris tidak (di sekolah).
• Klausa memiliki subjek dan predikat: adik membaca.

Kalimat | Contoh
Tunggal | Petani memanen padi.
Majemuk setara | Petani memanen padi, lalu istrinya menjemurnya.
Majemuk bertingkat | Petani memanen padi ketika cuaca cerah.
Majemuk campuran | Ketika cuaca cerah, petani memanen padi dan istrinya menjemurnya.
Aktif / pasif | Rani menulis surat. / Surat ditulis Rani.

Perluasan kalimat dengan kata yang membentuk anak kalimat atributif: Buku
yang kupinjam kemarin hilang. Predikatnya hilang, bukan kupinjam.

Diksi dan citraan
Pilihan kata membentuk sikap. Dirumahkan terdengar lebih halus daripada
dipecat; demonstran lebih netral daripada perusuh. Tanyakan mengapa penulis
memilih satu kata dan bukan sinonimnya.

4. Karya Sastra

Prosa: membaca lebih dalam

Yang dianalisis | Pertanyaan panduan
Tokoh bulat | Apa pertentangan di dalam dirinya? Apa yang mengubahnya?
Latar metaforis | Apakah tempat mewakili perasaan atau keadaan sosial?
Sudut pandang | Apa yang tidak diketahui pencerita? Apakah ia dapat dipercaya?
Konflik jamak | Bagaimana konflik batin dan sosial saling menguatkan?
Akhir terbuka | Bukti apa yang mendukung setiap kemungkinan?

Menilai tindakan tokoh dilakukan dengan melihat motif, akibat, dan nilai
masyarakat dalam cerita, lalu membandingkannya dengan nilai masa kini.

Nilai dalam karya
Nilai moral, sosial, budaya, agama, estetika, dan pendidikan. Untuk
membandingkan dua karya, tentukan tema yang sama lalu lihat perbedaan sikap
tokoh dan penyelesaiannya.

Sastra Melayu klasik

Bentuk | Ciri
Hikayat | Prosa; istana sentris, kemustahilan, kesaktian, anonim, arkais (syahdan, hatta, maka)
Pantun | 4 baris, 8–12 suku kata, rima a-b-a-b, sampiran dan isi
Syair | 4 baris, rima a-a-a-a, semuanya isi, bercerita
Gurindam | 2 baris, rima a-a, sebab-akibat, nasihat
Mantra | Diyakini berkekuatan gaib, repetitif
Seloka | Pantun berkait
Arkais | Arti | Arkais | Arti
syahdan, hatta | lalu, maka | titah | perintah/ucapan raja
beta, hamba | saya | bejana | wadah
masygul | sedih | inang | pengasuh
galuh | putri | bertitah | berkata (raja)

Contoh isi hikayat (parafrasa): "Syahdan, baginda masygul karena belum
berputra" berarti raja bersedih karena belum memiliki anak. Nilai yang tampak:
pentingnya keturunan dan doa dalam masyarakat istana.

Puisi

Unsur | Yang dicari
Diksi dan simbol | Kata yang membawa makna lain: senja dapat berarti usia tua
Citraan | Indra apa yang digugah
Rima dan irama | Bunyi yang menegaskan suasana
Enjambemen | Pemenggalan baris yang menunda makna
Nada dan suasana | Sikap penyair; perasaan yang muncul pada pembaca

Alih wahana: puisi menjadi prosa
Puisi berikut ditulis untuk materi ini:
Perahu kecil menggigil di dermaga
ibu menghitung lampu yang tak kembali
laut menyimpan nama
Prosa: Malam itu dermaga dingin. Sebuah perahu kecil terayun sendirian. Seorang
ibu berdiri memandangi lampu-lampu perahu yang pulang satu per satu, tetapi
lampu yang ia tunggu tidak muncul. Ia tahu laut telah mengambil orang yang
dicintainya.
Yang dipertahankan: kehilangan, latar dermaga, suasana duka. Yang berubah:
bentuk baris, urutan, dan kejelasan peristiwa.

Drama
Unsurnya dialog, tokoh, latar, konflik, dan petunjuk laku. Struktur: prolog, dialog
(orientasi, komplikasi, resolusi), epilog. Emosi tokoh dibaca dari kata, jeda, dan
kramagung, misalnya (menunduk, melipat surat).

Respons emosional
Tanggapan yang kuat menyebut perasaan, bagian teks yang menimbulkannya,
dan cara bahasa bekerja.
Contoh: "Larik laut menyimpan nama menimbulkan duka yang tenang karena
kematian tidak disebut langsung, tetapi dihaluskan lewat personifikasi."

Periode sastra Indonesia

Angkatan | Ciri dan contoh
Balai Pustaka (1920-an) | Adat dan kawin paksa; Sitti Nurbaya (Marah Rusli)
Pujangga Baru (1930-an) | Nasionalisme, romantik; Layar Terkembang (S. Takdir Alisjahbana)
Angkatan ''45 | Lugas, realistis, individualis; Chairil Anwar
Angkatan ''66 | Kritik sosial-politik; Taufiq Ismail
1970-an ke atas | Eksperimental, absurd; Sutardji Calzoum Bachri, Iwan Simatupang, Putu Wijaya
Reformasi dan 2000-an | Tema beragam; Ayu Utami, Andrea Hirata', 'TKA/Bahasa Indonesia/TKA_Bahasa_Indonesia_Tingkat_Lanjut_Materi_Lengkap.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Bahasa Indonesia (Wajib): Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'Bahasa Indonesia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Bahasa Indonesia (Wajib): Materi Lengkap', '1. Peta Kemampuan Membaca
2. Teks Informasi
3. Teks Fiksi
4. Kosakata dan Kebahasaan

1. Peta Kemampuan Membaca

Apa yang diukur
TKA Bahasa Indonesia berfokus pada membaca. Bacaannya teks informasi
(tunggal dan jamak) serta teks fiksi.

Strategi membaca

Strategi | Cara
Skimming | Baca judul, kalimat pertama tiap paragraf, dan penutup untuk gambaran umum
Scanning | Cari angka, nama, atau istilah tertentu
Membaca kritis | Tanyakan: siapa penulisnya, apa buktinya, apa yang tidak disebut
Anotasi | Tandai gagasan utama, bukti, dan kata hubung

Simpulan harus dapat ditunjuk buktinya di dalam teks. Pengetahuan pribadi
membantu memahami, tetapi tidak menggantikan isi teks.

2. Teks Informasi

Gagasan utama dan pola paragraf
Gagasan utama adalah pokok yang dibicarakan paragraf; kalimat utama
memuatnya; gagasan penjelas menguraikannya.
Contoh: "Bank sampah mengubah kebiasaan warga. Mereka kini memilah plastik
di rumah. Volume sampah yang dibuang ke TPA pun berkurang." Gagasan
utamanya bank sampah mengubah kebiasaan warga (deduktif); dua kalimat
berikutnya menjelaskan.
Pola pengembangan: sebab-akibat, perbandingan, contoh, klasifikasi, definisi,
kronologi, proses.

Jenis teks informasi

Teks | Tujuan | Struktur
Laporan hasil observasi | Memaparkan ciri objek secara umum | Definisi umum, deskripsi bagian, deskripsi manfaat
Eksplanasi | Menjelaskan proses atau sebab gejala | Identifikasi fenomena, rangkaian kejadian, ulasan
Prosedur | Memandu langkah | Tujuan, bahan/alat, langkah, penegasan ulang
Eksposisi | Meyakinkan lewat argumen | Tesis, argumentasi, penegasan ulang
Argumentasi | Membuktikan pendapat | Pendahuluan, isi argumen, simpulan
Berita | Mengabarkan fakta | Kepala, tubuh, ekor (5W + 1H)
Editorial | Sikap media terhadap isu | Pernyataan pendapat, argumentasi, penegasan
Biografi | Menceritakan hidup tokoh | Orientasi, peristiwa penting, reorientasi
Diskusi | Menyajikan dua sisi | Isu, argumen pro, argumen kontra, simpulan
Resensi | Menilai karya | Identitas, orientasi, sinopsis, analisis, evaluasi

Jenis pengetahuan dalam teks
• Faktual: data dan peristiwa. Konseptual: istilah, teori, hubungan
antargagasan.
• Prosedural: cara melakukan sesuatu. Metakognitif: kesadaran tentang cara
berpikir dan belajar.

Fakta, opini, dan argumen

Jenis | Ciri | Contoh
Fakta | Dapat diperiksa kebenarannya | Perpustakaan itu buka sejak 2019
Opini | Penilaian, saran, dugaan | Perpustakaan itu sangat nyaman
Argumen | Pendapat yang ditopang alasan dan bukti | Jam buka perlu ditambah karena 60% pengunjung datang sepulang kerja

Penanda opini: sebaiknya, mungkin, paling, menurut saya, tampaknya. Kalimat
berangka tidak otomatis fakta: tetap perlu sumber yang jelas.

Menyimpulkan dan memprediksi
Simpulan yang sah tidak lebih luas daripada buktinya. Kata semua, selalu, dan
pasti sering membuat simpulan berlebihan.
Contoh: Teks menyebut tiga dari lima kedai menaikkan harga. Simpulan sah:
sebagian besar kedai yang disebut menaikkan harga. Simpulan tidak sah: semua
kedai di kota itu menaikkan harga.

Membaca teks jamak
Dua teks dapat saling mendukung, melengkapi, atau bertentangan. Bandingkan
lewat tabel:

Aspek | Teks A | Teks B
Topik | Sepeda sebagai transportasi | Sepeda sebagai transportasi
Sudut pandang | Manfaat kesehatan | Keselamatan di jalan
Bukti | Data kebugaran | Data kecelakaan
Simpulan gabungan | Bersepeda bermanfaat bila jalurnya aman

Membaca data
Cara membaca: judul, satuan, sumbu, nilai tertinggi dan terendah, lalu tren. Dari
grafik: jumlah pengunjung naik tiap tahun sampai 2024 (42 menjadi 61 ribu), lalu
turun menjadi 58 ribu pada 2025. Grafik tidak menjelaskan penyebab penurunan.

Menilai mutu informasi
• Akurat: sesuai data dan sumber tepercaya. Relevan: berkaitan dengan topik.
• Cukup: menjawab pertanyaan pokok. Mutakhir: tanggal data masih sesuai.
Berimbang: tidak menutupi sisi lain.

3. Teks Fiksi

Unsur intrinsik

Unsur | Penjelasan
Tema | Gagasan dasar cerita; dinyatakan sebagai persoalan, bukan satu tokoh
Tokoh dan penokohan | Analitik (dijelaskan langsung) atau dramatik (lewat dialog, tindakan, pikiran, reaksi tokoh lain)
Latar | Tempat, waktu, suasana/sosial; dapat konkret atau abstrak
Alur | Maju, mundur, campuran
Sudut pandang | Orang pertama (pelaku utama/sampingan), orang ketiga (terbatas/serbatahu), campuran
Amanat | Pesan yang disimpulkan dari peristiwa
Gaya bahasa | Pilihan kata, majas, citraan

Tokoh bulat memiliki sisi baik dan buruk serta dapat berubah; tokoh datar
hanya menampilkan satu sifat. Konflik dapat bersifat batin, antartokoh, dengan
lingkungan, atau dengan masyarakat.

Realisme dan absurd
Fiksi realisme menyajikan peristiwa yang masuk akal. Fiksi absurd sengaja
melanggar logika untuk menggambarkan kegelisahan atau makna simbolis.
Bacalah unsur ganjil sebagai simbol, bukan kesalahan.

Contoh pembacaan
Pak Darma menyapu halaman yang sudah bersih.
"Nanti Rafi pulang," katanya pada sapu itu.
Di meja, dua gelas teh telah dingin sejak kemarin.
Kutipan di atas dibuat untuk materi ini. Pembacaannya:
• Tersurat: Pak Darma menyapu, menyiapkan dua gelas teh, menyebut Rafi.
• Tersirat: ia menunggu orang yang belum datang; bukti: halaman sudah bersih
dan teh dingin sejak kemarin.
• Suasana: sepi dan rindu. Penokohan dramatik lewat tindakan dan ucapan
kepada benda.
• Prediksi wajar: penantiannya berlanjut atau ia menerima kabar tentang Rafi.

Puisi dan drama
• Puisi: diksi, rima, citraan, majas, tipografi (unsur fisik); tema, rasa, nada, amanat
(unsur batin).
• Drama: dialog, tokoh, babak/adegan, dan petunjuk laku (kramagung) yang
menunjukkan gerak atau emosi.

Majas dan citraan

Majas | Arti | Contoh
Personifikasi | Benda bertindak seperti manusia | Angin membisikkan namamu
Metafora | Perbandingan langsung | Buku adalah jendela dunia
Simile | Perbandingan dengan kata pembanding | Wajahnya seperti kapas
Hiperbola | Melebih-lebihkan | Tangisnya membanjiri kota
Ironi | Sindiran dengan makna berlawanan | Rapi sekali kamarmu, sampai lantainya tak terlihat
Litotes | Merendahkan diri | Mampirlah ke gubuk kami
Metonimia | Merek/ciri menggantikan benda | Ia minum Aqua
Sinekdoke | Sebagian untuk seluruh, atau sebaliknya | Tiap kepala membayar iuran
Paradoks | Pertentangan yang mengandung kebenaran | Ia kesepian di tengah keramaian

Citraan: penglihatan, pendengaran, penciuman, pencecapan, perabaan, gerak.

4. Kosakata dan Kebahasaan

Makna kata
• Denotatif (makna sebenarnya) dan konotatif (makna tambahan). Leksikal
(makna kamus) dan gramatikal (setelah berimbuhan atau dalam konteks).
• Sinonim, antonim, homonim, polisemi (satu kata banyak makna berkaitan),
hiponim-hipernim (mawar–bunga).
• Perubahan makna: meluas (bapak), menyempit (sarjana), ameliorasi (istri lebih
halus daripada bini), peyorasi (gerombolan).
Makna kata sulit dapat ditebak dari definisi, contoh, lawan kata, dan kalimat di
sekitarnya.

Kata serapan

Asal | Contoh
Sanskerta | bahasa, dosa, guru, negara, wanita
Arab | adil, kitab, musyawarah, wajib, ilmu
Belanda | kantor, handuk, rekening, apotek
Inggris | komputer, tes, manajemen
Portugis | jendela, meja, sepatu, gereja
Tionghoa | bakso, lumpia, cat
Daerah | unggah, unduh, luwes (Jawa); nyeri (Sunda)

Penyerapan dapat berupa adopsi (radio), adaptasi (option menjadi opsi), dan
terjemahan (feedback menjadi umpan balik).

Hubungan antarkalimat

Hubungan | Kata hubung
Penambahan | selain itu, bahkan, lagi pula
Pertentangan | namun, sebaliknya, akan tetapi
Sebab-akibat | karena, sehingga, oleh karena itu
Urutan | mula-mula, kemudian, akhirnya
Syarat | jika, asalkan, apabila
Tujuan | agar, supaya
Contoh/simpulan | misalnya / dengan demikian

Rujukan: kata ini, itu, tersebut, -nya, ia menunjuk unsur lain. Pastikan acuannya
jelas.

Kalimat efektif
Ciri: sepadan (subjek dan predikat jelas), sejajar, hemat, cermat, padu, logis.

Masalah | Tidak efektif | Efektif
Subjek kabur | Bagi siswa wajib hadir. | Siswa wajib hadir.
Boros | Para siswa-siswa berkumpul. | Para siswa berkumpul.
Tidak sejajar | Tugasnya menyapu dan penyiraman. | Tugasnya menyapu dan menyiram.
Tidak logis | Waktu dan tempat kami persilakan. | Bapak Kepala Sekolah kami persilakan.

Ejaan (EYD V)
• Kapital: awal kalimat, nama orang, nama geografi, gelar yang diikuti nama.
• Kata depan dipisah (di rumah), awalan digabung (dibaca). Pun dipisah kecuali
pada kata seperti walaupun, meskipun.
• Koma dipakai sebelum tetapi dan sedangkan, setelah anak kalimat di awal, dan
setelah namun atau oleh karena itu di awal kalimat.
• Baku: analisis, apotek, izin, risiko, praktik, sistem, aktivitas, nasihat.', 'TKA/Bahasa Indonesia/TKA_Bahasa_Indonesia_Wajib_Materi_Lengkap.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Bahasa Inggris Tingkat Lanjut: Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'Bahasa Inggris';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Bahasa Inggris Tingkat Lanjut: Materi Lengkap', '1. Advanced Reading
2. Exposition
3. Discussion
4. Evaluating Arguments
5. Language for Complex Texts
6. Summarizing and Responding

1. Advanced Reading

Yang diukur
Teksnya exposition dan discussion tentang teknologi serta isu faktual, dengan
kalimat kompleks (sekitar 300–400 kata).

Cara membaca teks panjang
Tandai kalimat yang memuat however, yet, despite, the real issue is. Sesudah
penanda itu, penulis sering menyatakan pandangan sebenarnya.

2. Exposition

Dua jenis exposition

Aspect | Analytical | Hortatory
Purpose | Persuade that something is true/important | Persuade readers to act
Opening | Thesis | Thesis
Body | Arguments and evidence | Arguments and evidence
Ending | Reiteration | Recommendation
Signals | therefore, clearly | should, must, need to

Model text
Teks berikut ditulis untuk materi ini.
Repair Before You Replace
[1] Many people replace a phone the moment its battery weakens. Yet the habit of
discarding devices that still work is costly, both for households and for the
environment. Repair should be the first option, not the last.
[2] The strongest reason is material. A phone contains metals that must be mined,
refined, and transported. Extending its life by even one year delays the need to
repeat that process. Critics argue that new models consume less power. This may
be true, but for small devices much of the environmental burden comes from
manufacturing rather than daily charging.
[3] Repair also keeps skills and money in the community. A neighbourhood
technician earns income from work that cannot easily be moved elsewhere.
Admittedly, repairs are not always cheap, particularly when spare parts are sealed
or sold only to authorised shops. That, however, is a problem of design and policy,
not a weakness of repair itself.
[4] Throwing away a working device is therefore rarely as sensible as it appears. A
repaired phone may be less glamorous, but it is often the wiser purchase.

Analisis model

Par. | Function | Notes
1 | Background and thesis | Yet membalik kebiasaan umum menjadi masalah
2 | Argument 1 + rebuttal | Critics argue ... This may be true, but mengakui lalu membatasi keberatan
3 | Argument 2 + concession | Admittedly mengakui kelemahan; however mengembalikan posisi
4 | Reiteration | Menegaskan tesis tanpa argumen baru

• Pandangan penulis: mendukung perbaikan, tetapi mengakui kendala harga.
• Tersirat: aturan yang membuka akses suku cadang akan membuat perbaikan
lebih menarik.
• Fakta yang dapat diperiksa: ponsel mengandung logam. Opini: the wiser
purchase.
• Kelemahan: tidak ada angka atau sumber; klaim beban produksi perlu bukti.

3. Discussion

Struktur dan bahasa

Stage | Content
Issue | Memperkenalkan masalah dan adanya dua pandangan
Arguments for | Alasan pendukung dan elaborasi
Arguments against | Alasan penolak dan elaborasi
Conclusion / recommendation | Penilaian seimbang atau saran

Exposition membela satu posisi; discussion menimbang beberapa posisi sebelum
menyimpulkan.

Model text
Should Schools Use AI Tutors?
[1] Software that answers students'' questions instantly is entering classrooms.
Whether it supports or weakens learning remains a matter of debate.
[2] Supporters point to access. A student who is too shy to ask in class can request
a third explanation without embarrassment, and help is available at night.
Teachers, meanwhile, may gain time for discussion if routine questions are
handled elsewhere.
[3] Opponents are less optimistic. They warn that quick answers can replace the
effort that makes knowledge last. Moreover, such systems occasionally produce
confident errors, which beginners are the least able to notice. There is also the
question of who stores the students'' data.
[4] Both sides, in fact, agree on one point: the outcome depends on use. Schools
that treat the tool as a source to be checked, rather than an authority, are more
likely to benefit. A limited trial with clear privacy rules would be a sensible start.

Analisis model
• Issue netral: remains a matter of debate. Penanda pihak: Supporters point to,
Opponents warn.
• Pandangan penulis baru muncul di paragraf 4: terbuka, tetapi bersyarat.
• confident errors berarti jawaban salah yang disampaikan dengan yakin;
risikonya terbesar bagi pemula karena mereka sulit mengenalinya.
• Implikasi: sekolah tanpa aturan privasi sebaiknya belum memulai uji coba.
• Kata which menunjuk confident errors, bukan systems.

Menggabungkan dua teks

Aspect | Text 1 | Text 2
Type | Exposition | Discussion
Topic | Repairing devices | AI tutors
Stance | Clearly in favour | Conditional
Shared idea | Technology should be used deliberately | Technology should be used deliberately

4. Evaluating Arguments

Unsur argumen
Question | What to check
Is it accurate? | Apakah angka punya sumber dan tahun?
Is it relevant? | Apakah bukti menjawab klaim yang sama?
Is it sufficient? | Satu contoh tidak mewakili semua
Is it fair? | Apakah pandangan lawan disajikan apa adanya?
Is it logical? | Korelasi tidak sama dengan sebab-akibat

Common fallacies

Fallacy | Example
Hasty generalization | Two apps failed, so all learning apps are useless.
False cause | Sales rose after the new logo, so the logo caused it.
Straw man | You want fewer cars? So you hate drivers.
False dilemma | Either ban phones or accept failure.
Appeal to authority | A famous singer says this diet works.
Slippery slope | If we allow one late task, nobody will ever study.

Tone, stance, and certainty
• Tone: neutral, critical, cautious, optimistic, sceptical, ironic, concerned.
• Hedging melemahkan klaim: tends to, appears to, some evidence suggests.
Boosting menguatkan: clearly, undoubtedly.
• Kata bermuatan: claim (meragukan) berbeda dari show (menerima); merely,
so-called sering menandai ketidaksetujuan.

5. Language for Complex Texts

Struktur kalimat

Structure | Example | Meaning
Reduced relative | Parts sold online are cheaper. | which are sold
Participle clause | Having read the report, she objected. | after she had read
Inversion | Not only is it cheap, but it also lasts. | penekanan
Cleft sentence | It is design that matters. | menyorot unsur
Nominalization | The reduction of waste ... | reduce menjadi benda
Mixed conditional | If we had invested, we would be ready now. | lalu berdampak kini
Concession | Despite the cost, demand grew. | meskipun

Untuk memahami kalimat panjang: cari kata kerja utama, tentukan subjeknya, lalu
sisihkan anak kalimat.
Contoh: "The policy that several cities introduced last year has reduced traffic."
Subjek inti the policy; kata kerja utama has reduced.

Penghubung akademik

Function | Expressions
Adding | furthermore, in addition, not only ... but also
Contrasting | whereas, nevertheless, on the other hand, in contrast
Conceding | admittedly, although, granted that
Cause and effect | consequently, thus, owing to, leads to
Exemplifying | for instance, namely, to illustrate
Concluding | overall, in short, on balance

Kosakata akademik

Word | Arti | Word | Arti
assess | menilai | mitigate | mengurangi dampak
burden | beban | novel | baru
compelling | meyakinkan | outweigh | melebihi
controversial | diperdebatkan | prevalent | umum terjadi
drawback | kelemahan | reluctant | enggan
feasible | dapat dilakukan | substantial | cukup besar
inevitable | tak terhindarkan | sustain | mempertahankan

Collocations: raise awareness, pose a threat, draw a conclusion, reach a
consensus, address an issue, play a crucial role.

Topik yang sering muncul

Topic | Useful words
Technology and AI | automation, algorithm, privacy, bias, breakthrough
Environment | emissions, renewable, biodiversity, conservation
Health | prevention, well-being, sedentary
Work and economy | remote work, inequality, workforce
Media | misinformation, source, credibility

6. Summarizing and Responding

Ringkasan
Contoh ringkasan teks 2: AI tutors can widen access and free teachers'' time,
but they may weaken effort, spread errors, and raise privacy concerns; a limited,
well-regulated trial is therefore advisable.
Ringkasan itu memuat kedua sisi dan simpulan. Ringkasan yang hanya menyebut
manfaat akan menyesatkan.

Parafrasa
Ubah struktur dan kata, pertahankan makna serta tingkat keyakinan. Repairs may
reduce waste tidak boleh menjadi Repairs eliminate waste.

Tanggapan kritis
Pola: ringkas klaim, nilai bukti, sampaikan posisi, beri alasan.
Contoh: The writer''s case for repair is persuasive because it answers a likely
objection. However, without figures on manufacturing impact, the second
paragraph asks readers to accept its key claim on trust.', 'TKA/Bahasa Inggris/TKA_Bahasa_Inggris_Tingkat_Lanjut_Materi_Lengkap.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Bahasa Inggris (Wajib): Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'Bahasa Inggris';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Bahasa Inggris (Wajib): Materi Lengkap', '1. Reading Skills
2. Descriptive Text
3. Recount Text
4. Narrative Text
5. Procedure Text
6. Analytical Exposition
7. Short Functional Texts and Multiple Sources
8. Grammar and Vocabulary for Reading

1. Reading Skills

Yang diukur
TKA Bahasa Inggris mengukur kemampuan membaca. Jenis teksnya descriptive,
recount, narrative, procedure, dan analytical exposition dalam konteks sehari-hari,
vokasional, dan akademik.

Keterampilan inti

Skill | Cara
Main idea | Cari hal yang dibahas hampir semua kalimat; cek kalimat pertama dan terakhir
Supporting detail | Cocokkan kata kunci atau parafrasanya
Inference | Gabungkan dua petunjuk; pilih simpulan yang tidak melebihi teks
Reference | Kata it, they, this, which biasanya menunjuk benda yang disebut sebelumnya
Vocabulary in context | Gunakan definisi, contoh, lawan kata, dan nada kalimat
Purpose | to describe, to retell, to entertain, to explain how, to persuade
Audience | Lihat pilihan kata: visitors, new employees, parents
Summary | Satu gagasan utama ditambah hal penting, tanpa contoh kecil

Contoh: "The café has removed all plastic straws. Customers now receive a paper
one only if they ask." One menunjuk straw. Inferensinya: kafe ingin mengurangi
sampah.

Fakta dan opini
• Fact: The museum opened in 1998. Dapat diperiksa.
• Opinion: It is the most exciting museum in town. Penanda: best, should, I think,
beautiful, probably.

2. Descriptive Text

Ciri

Aspek | Penjelasan
Purpose | Menggambarkan orang, tempat, benda, atau hewan tertentu
Structure | Identification, description
Language | Simple present, adjectives, have/has, there is/are, preposisi tempat

Urutan adjektiva: opinion, size, age, shape, color, origin, material + noun. Contoh:
a beautiful small old round brown Javanese wooden table.

Contoh dan analisis
Kali Biru Library stands beside a quiet river.
It has two floors and a small reading garden.
The wooden shelves are low, so children can reach the books easily.
• Identification: kalimat pertama. Description: kalimat kedua dan ketiga.
• so menunjukkan akibat. It menunjuk Kali Biru Library.
• Inferensi: perancangnya memperhatikan pengunjung anak-anak.

3. Recount Text

Ciri

Aspek | Penjelasan
Purpose | Menceritakan kembali pengalaman atau peristiwa masa lalu
Structure | Orientation, series of events, re-orientation
Language | Simple past, time connectives (first, then, after that, finally), action verbs
Types | Personal, factual/historical, biographical

Contoh dan analisis
Last Saturday, our class joined a beach clean-up.
We arrived at six and collected rubbish for two hours.
After that, we weighed the bags. We had gathered 85 kilograms!
I went home tired but proud.
Urutan kejadian: tiba, mengumpulkan sampah, menimbang, pulang. Had gathered
(past perfect) menandai kejadian yang mendahului penimbangan. Kalimat terakhir
adalah re-orientation.

4. Narrative Text

Ciri

Aspek | Penjelasan
Purpose | Menghibur dan menyampaikan pesan lewat cerita
Structure | Orientation, complication, resolution, (coda/moral value)
Language | Past tense, dialogue, adjectives, saying and thinking verbs
Types | Fable, legend, myth, fairy tale, folktale, short story

Contoh dan analisis
A young crab laughed at the slow snail every day.
One night, a storm covered the beach with sand.
The crab could not find his hole, but the snail knew every stone.
"Follow me," said the snail. The crab never laughed again.
• Karakter: snail sabar dan pemaaf (menolong yang mengejeknya); crab
sombong, lalu berubah.
• Pesan: jangan meremehkan orang lain. Bukti: pertolongan siput dan kalimat
terakhir.
• Fantasi: hewan berbicara. Realitas: badai dapat menimbun pantai dengan pasir.
Narrative memiliki konflik yang harus diselesaikan; recount hanya menuturkan
rangkaian peristiwa.

5. Procedure Text

Ciri

Aspek | Penjelasan
Purpose | Menjelaskan cara membuat atau melakukan sesuatu
Structure | Goal, materials/ingredients, steps, (result/tips)
Language | Imperative (mix, turn off), sequence words, adverbs, measurements
Forms | Recipe, manual, safety instruction, tips

Contoh dan analisis
Langkah pertama adalah tindakan pencegahan: kipas masih terhubung listrik
berbahaya. Completely menegaskan syarat sebelum langkah terakhir. Until,
before, unless sering menentukan urutan dan syarat.

Expression | Arti
Make sure / Ensure | Pastikan
Avoid + V-ing | Hindari
Do not ... unless | Jangan ... kecuali
Keep out of reach of children | Jauhkan dari jangkauan anak

6. Analytical Exposition

Ciri

Aspek | Penjelasan
Purpose | Meyakinkan pembaca bahwa suatu hal penting
Structure | Thesis, arguments (point + elaboration), reiteration
Language | Simple present, connectives (firstly, moreover, therefore), modals, evaluative words

Analytical exposition mengakhiri dengan penegasan ulang; hortatory exposition
mengakhiri dengan rekomendasi.

Contoh dan analisis
School gardens deserve a place in every school.
Firstly, they turn science lessons into real experience.
Moreover, students who grow vegetables are more willing to eat them.
For these reasons, a garden is a useful classroom without walls.
Thesis pada kalimat pertama, dua argumen, lalu reiteration. Argumen kedua akan
lebih kuat bila menyebut data atau sumber.

7. Short Functional Texts and Multiple Sources

Teks fungsional
Announcement, invitation, email, notice, advertisement, dan caption diuji lewat
tujuan, penerima, dan detail waktu/tempat.
NOTICE: The pool will be closed on 5–6 May for repairs.
Members may use the City Pool free of charge by showing their card.
Tujuan: memberi tahu penutupan sementara. Syarat gratis: menjadi anggota dan
menunjukkan kartu.

Menggabungkan sumber
Catat informasi yang sama, berbeda, dan saling melengkapi. Text 1 says the bus
leaves at 7; Text 2 says boarding closes ten minutes earlier. Jadi penumpang harus
naik sebelum pukul 6.50.

8. Grammar and Vocabulary for Reading

Tenses

Tense | Pattern | Example
Simple present | V1 / V1+s | Bees make honey.
Present continuous | is/am/are + V-ing | They are waiting.
Present perfect | has/have + V3 | She has finished.
Simple past | V2 | We met in May.
Past continuous | was/were + V-ing | I was cooking when he called.
Past perfect | had + V3 | The train had left before we arrived.
Future | will / going to + V1 | It will rain.

Struktur penting
• Passive: be + V3. The bridge was built in 1930.
• Relative clause: who (orang), which (benda), where (tempat), whose
(kepemilikan).
• Conditional: nyata (If it rains, we will stay), tidak nyata kini (If I had time, I
would join), masa lalu (If I had known, I would have come).
• Comparison: cheaper than, as fast as, the most useful.
• Modals: must (wajib), should (saran), may/might (kemungkinan), can
(mampu/izin).

Kata hubung

Relation | Words
Addition | and, also, moreover, besides
Contrast | but, however, although, while
Cause | because, since, due to
Effect | so, therefore, as a result
Sequence | first, next, meanwhile, finally
Example | for example, such as

Kosakata dari imbuhan

Affix | Meaning | Example
un-, in-, dis- | tidak | unfair, incorrect, disagree
re- | kembali | reuse, rebuild
-less / -ful | tanpa / penuh | careless, helpful
-tion, -ment, -ness | kata benda | creation, movement, kindness
-able | dapat di- | washable

False friends: actually (sebenarnya), eventually (akhirnya), sensible (bijaksana),
library (perpustakaan).', 'TKA/Bahasa Inggris/TKA_Bahasa_Inggris_Wajib_Materi_Lengkap.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Sel dan Metabolisme' FROM mata_pelajaran WHERE nama_mapel = 'Biologi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Sel dan Metabolisme', 'Sel
Prokariot tanpa membran inti; eukariot memiliki membran inti. Organel:
mitokondria (respirasi), ribosom (protein), RE (sintesis dan transpor), Golgi
(pengemasan), lisosom (pencernaan), kloroplas (fotosintesis). Dinding sel pada
tumbuhan.

Transpor membran
Difusi, osmosis, difusi terfasilitasi (tanpa energi); transpor aktif, endositosis,
eksositosis (perlu energi).

Enzim dan respirasi
Enzim menurunkan energi aktivasi. Glikolisis (sitoplasma), dekarboksilasi oksidatif
dan Krebs (matriks), transpor elektron (krista). Anaerob menghasilkan etanol atau
laktat.

Fotosintesis
Reaksi terang di tilakoid (ATP, NADPH, O2); siklus Calvin di stroma (gula).

Pembelahan
Mitosis: 2 sel 2n identik. Meiosis: 4 sel n beragam.', 'TKA/Biologi/TKA_Biologi_1_Sel_dan_Metabolisme.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Genetika dan Evolusi' FROM mata_pelajaran WHERE nama_mapel = 'Biologi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Genetika dan Evolusi', 'Materi genetik
DNA (A-T, G-C), RNA (A-U, G-C). Replikasi semikonservatif; transkripsi di inti;
translasi di ribosom.

Pewarisan Mendel
Monohibrid Aa × Aa: genotipe 1 : 2 : 1
fenotipe 3 : 1
Dihibrid AaBb × AaBb: fenotipe 9 : 3 : 3 : 1
Penyimpangan: intermediet, kodominan, epistasis, polimeri, pautan, pindah silang,
pautan seks (buta warna, hemofilia pada X).
A a
A AA Aa
a Aa aa

Mutasi
Gen (substitusi, insersi, delesi) dan kromosom (delesi, duplikasi, inversi,
translokasi, aneuploidi).

Evolusi
Seleksi alam (Darwin), mutasi, rekombinasi, aliran gen, hanyutan genetik. Bukti:
fosil, organ homolog dan analog, embriologi, DNA.
Hardy-Weinberg: p + q = 1
p² + 2pq + q² = 1

Bioteknologi
Konvensional (fermentasi), modern (rekayasa genetika, PCR, kultur jaringan,
kloning).', 'TKA/Biologi/TKA_Biologi_2_Genetika_dan_Evolusi.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Sistem Organ Manusia' FROM mata_pelajaran WHERE nama_mapel = 'Biologi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Sistem Organ Manusia', 'Gerak dan sirkulasi
Rangka, sendi, otot (lurik, polos, jantung). Darah: eritrosit (oksigen), leukosit
(imun), trombosit (pembekuan). Peredaran kecil: jantung-paru; besar:
jantung-tubuh.

Pencernaan
Mulut (amilase), lambung (pepsin, HCl), usus halus (pencernaan akhir dan
penyerapan), usus besar (air).

Pernapasan dan ekskresi
Pertukaran gas di alveolus. Ginjal: filtrasi (glomerulus), reabsorpsi (tubulus
proksimal dan lengkung Henle), augmentasi (tubulus distal).

Koordinasi
Saraf (cepat): reseptor, saraf sensorik, pusat, saraf motorik, efektor. Hormon (lebih
lambat): insulin menurunkan dan glukagon menaikkan gula darah.

Imun dan reproduksi
Pertahanan nonspesifik (kulit, fagosit) dan spesifik (limfosit B antibodi, limfosit T).
Spermatogenesis di testis, oogenesis di ovarium; siklus haid diatur FSH, LH,
estrogen, progesteron.', 'TKA/Biologi/TKA_Biologi_3_Sistem_Organ_Manusia.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Keanekaragaman Hayati dan Ekologi' FROM mata_pelajaran WHERE nama_mapel = 'Biologi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Keanekaragaman Hayati dan Ekologi', 'Klasifikasi
Takson: domain, kingdom, filum/divisi, kelas, ordo, famili, genus, spesies. Nama
ilmiah dua kata (Oryza sativa).

Kelompok organisme
Virus (aseluler), bakteri dan arkea, protista, jamur (heterotrof, dinding kitin),
tumbuhan (lumut, paku, berbiji), hewan (invertebrata dan vertebrata).

Ekosistem
Komponen biotik dan abiotik. Rantai makanan: produsen, konsumen, pengurai.
Piramida energi: energi yang pindah antartingkat sekitar 10%.

Daur dan interaksi
Daur air, karbon, nitrogen, fosfor. Simbiosis mutualisme, komensalisme,
parasitisme.

Lingkungan
Pencemaran, eutrofikasi, pemanasan global. Konservasi in situ (taman nasional)
dan ex situ (kebun binatang, kebun raya).', 'TKA/Biologi/TKA_Biologi_4_Keanekaragaman_dan_Ekologi.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Ekonomi: Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'Ekonomi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Ekonomi: Materi Lengkap', '1. Konsep Dasar Ilmu Ekonomi
2. Ekonomi Mikro
3. Ekonomi Makro
4. Ekonomi Internasional
5. Akuntansi Keuangan Dasar

1. Konsep Dasar Ilmu Ekonomi

Kelangkaan dan pilihan
Inti masalah ekonomi: kebutuhan tidak terbatas, sedangkan alat pemuasnya
terbatas. Penyebab kelangkaan: keterbatasan sumber daya, pertumbuhan
penduduk, perbedaan letak geografis, kerusakan alam, dan kemampuan produksi.
• Kebutuhan menurut intensitas: primer, sekunder, tersier; menurut waktu:
sekarang, mendatang, mendesak; menurut sifat: jasmani, rohani; menurut
subjek: individu, umum.
• Barang: ekonomis, bebas, ilith (merugikan bila berlebih); substitusi atau
komplementer.
• Masalah pokok ekonomi modern: what, how, for whom.

Biaya peluang
Biaya peluang adalah nilai alternatif terbaik yang dikorbankan ketika memilih.
Contoh: Rani memilih kuliah. Ia melepas tawaran kerja bergaji Rp4 juta dan Rp3
juta per bulan. Biaya peluangnya Rp4 juta, bukan jumlah keduanya.

Prinsip, motif, sistem ekonomi

Sistem | Ciri | Kelemahan
Tradisional | Adat, barter, kebutuhan sendiri | Produktivitas rendah
Komando | Negara mengatur produksi | Inisiatif individu lemah
Pasar | Harga dan swasta dominan | Ketimpangan, monopoli
Campuran | Pasar dengan peran pemerintah | Butuh pengaturan seimbang

Indonesia menganut sistem ekonomi Pancasila (Pasal 33 UUD 1945): asas
kekeluargaan, negara menguasai cabang produksi penting, dan sumber daya
untuk kemakmuran rakyat.

Kegiatan ekonomi

Faktor produksi | Jenis | Balas jasa
Sumber daya alam | Asli | Sewa
Tenaga kerja | Asli | Upah
Modal | Turunan | Bunga
Kewirausahaan | Turunan | Laba

• Produksi menambah nilai guna: bentuk, tempat, waktu, kepemilikan,
pelayanan.
• Distribusi langsung, semi langsung, tidak langsung.
• Konsumsi: kepuasan total dan marginal. Hukum Gossen I: kepuasan tambahan
makin menurun. Gossen II: konsumen menyamakan MU per rupiah.
Syarat optimum konsumen: MUx/Px = MUy/Py

2. Ekonomi Mikro

Permintaan dan penawaran
• Hukum permintaan: harga naik, jumlah diminta turun (ceteris paribus).
• Hukum penawaran: harga naik, jumlah ditawarkan naik.
• Penggeser permintaan: pendapatan, selera, harga barang lain, jumlah
penduduk, ekspektasi.
• Penggeser penawaran: biaya produksi, teknologi, pajak, subsidi, jumlah
produsen, ekspektasi.
Perubahan harga barang itu sendiri menggerakkan titik di sepanjang kurva;
faktor lain menggeser kurva.
Fungsi: (P − P1)/(P2 − P1) = (Q − Q1)/(Q2 − Q1)
Permintaan: Q = a − bP; penawaran: Q = −a + bP

Keseimbangan pasar
Contoh: Qd = 100 − 2P dan Qs = −20 + 4P. Saat seimbang 100 − 2P = −20 + 4P,
sehingga 6P = 120, P = 20, dan Q = 60.

Kejadian | Pengaruh pajak | Pengaruh subsidi
Fungsi penawaran | P = f(Q) + t | P = f(Q) − s
Harga | Naik | Turun
Jumlah | Turun | Naik

Kebijakan harga
Elastisitas
E = (%ΔQ) / (%ΔP) = (ΔQ/ΔP) × (P/Q)
Dari fungsi: E = b × (P/Q)
Contoh: Harga naik dari 1.000 ke 1.200 (20%), jumlah turun dari 50 ke 45 (10%).
E = 10/20 = 0,5, bersifat inelastis. Menaikkan harga akan menambah penerimaan.
Permintaan cenderung elastis bila banyak pengganti, barang mewah, dan waktu
penyesuaian panjang.

Biaya, penerimaan, laba
TC = FC + VC; AC = TC/Q; MC = ΔTC/ΔQ
TR = P × Q; Laba = TR − TC; laba maksimum: MR = MC
BEP (unit) = FC / (P − AVC)
Contoh: FC Rp6.000.000, harga Rp50.000, biaya variabel Rp30.000 per unit. BEP
= 6.000.000 / 20.000 = 300 unit.

Bentuk pasar

Pasar | Penjual | Produk | Contoh
Persaingan sempurna | Sangat banyak | Homogen; penjual price taker | Mendekati: beras, gabah
Monopolistik | Banyak | Terdiferensiasi | Pakaian, sabun
Oligopoli | Beberapa | Homogen/berbeda; saling bergantung | Semen, telekomunikasi
Monopoli | Satu | Tanpa pengganti dekat | Jaringan listrik
Monopsoni | Satu pembeli | Pembeli menentukan harga | Pabrik susu di sentra peternak

3. Ekonomi Makro

Pendapatan nasional
Pendekatan | Rumus
Produksi | Jumlah nilai tambah semua sektor
Pengeluaran | Y = C + I + G + (X − M)
Pendapatan | Y = r + w + i + p (sewa, upah, bunga, laba)
Pendapatan per kapita = pendapatan nasional / jumlah penduduk
Pertumbuhan = (PDB riilt − PDB riilt-1) / PDB riilt-1 × 100%
C = a + bY; S = −a + (1 − b)Y; multiplier = 1/(1 − MPC)
Contoh: MPC = 0,8 menghasilkan multiplier 1/(0,2) = 5. Investasi tambahan Rp10
triliun menaikkan pendapatan nasional Rp50 triliun.

Pertumbuhan dan pembangunan
Pertumbuhan adalah kenaikan output riil. Pembangunan lebih luas: mencakup
perubahan struktur, pemerataan, dan mutu hidup (IPM: kesehatan, pendidikan,
standar hidup).

Tokoh | Teori
Adam Smith | Pembagian kerja dan akumulasi modal
Rostow | Lima tahap: tradisional, prasyarat lepas landas, lepas landas, menuju kedewasaan, konsumsi tinggi
Schumpeter | Inovasi wirausaha
Harrod-Domar | Investasi menambah permintaan dan kapasitas
Solow | Modal, tenaga kerja, teknologi

Ketenagakerjaan
TPAK = angkatan kerja / penduduk usia kerja × 100%
TPT = penganggur / angkatan kerja × 100%
Contoh: Usia kerja 200 juta, angkatan kerja 140 juta, penganggur 7 juta. TPAK =
70% dan TPT = 5%.

Pengangguran | Penyebab | Solusi
Friksional | Masa mencari atau pindah kerja | Informasi lowongan
Struktural | Perubahan struktur ekonomi/keahlian | Pelatihan ulang
Siklikal | Resesi | Stimulus permintaan
Musiman | Pergantian musim | Pekerjaan sampingan
Teknologi | Digantikan mesin | Peningkatan keterampilan

Sistem upah: waktu, satuan, borongan, bonus, mitra usaha. Upah minimum
ditetapkan pemerintah daerah untuk melindungi pekerja.

Indeks harga dan inflasi
IHK = harga tahun berjalan / harga tahun dasar × 100
Laspeyres = Σ(Pn × Qo) / Σ(Po × Qo) × 100
Paasche = Σ(Pn × Qn) / Σ(Po × Qn) × 100
Inflasi = (IHKn − IHKn-1) / IHKn-1 × 100%
Contoh: IHK naik dari 105 menjadi 109,2. Inflasi = 4,2/105 × 100% = 4%.
• Menurut tingkat per tahun: ringan (< 10%), sedang (10–30%), berat (30–100%),
hiperinflasi (> 100%).
• Dirugikan: penerima pendapatan tetap, penabung, kreditur. Diuntungkan:
debitur, pemilik aset riil.

Uang, bank, dan kebijakan moneter
Fungsi asli uang: alat tukar dan satuan hitung. Fungsi turunan: alat bayar,
penyimpan nilai, pembentuk modal. Motif memegang uang (Keynes): transaksi,
berjaga-jaga, spekulasi.
Teori kuantitas (Fisher): M × V = P × T
M1 = uang kartal + giral; M2 = M1 + uang kuasi (+ surat berharga
tertentu)

Instrumen moneter | Atasi inflasi (kontraktif) | Atasi resesi (ekspansif)
Operasi pasar terbuka | Menjual surat berharga | Membeli surat berharga
Suku bunga acuan | Naik | Turun
Giro wajib minimum | Naik | Turun
Kredit selektif | Diperketat | Dilonggarkan

Bank umum: kredit aktif (menyalurkan), pasif (menghimpun: giro, tabungan,
deposito), dan jasa (transfer, inkaso, L/C). Prinsip 5C: character, capacity, capital,
collateral, condition.
Pasar modal memperjualbelikan saham (bukti kepemilikan; dividen, capital gain)
dan obligasi (surat utang; kupon) di Bursa Efek Indonesia.

Kebijakan fiskal, APBN, dan perpajakan
Fungsi APBN: otorisasi, perencanaan, pengawasan, alokasi, distribusi, stabilisasi.
Pendapatan berasal dari pajak, PNBP, dan hibah; belanja terdiri atas belanja pusat
dan transfer ke daerah. Fiskal ekspansif menaikkan belanja atau menurunkan
pajak; kontraktif sebaliknya.

Penggolongan pajak | Contoh
Langsung / tak langsung | PPh, PBB / PPN, cukai
Pusat / daerah | PPh, PPN / pajak kendaraan, restoran
Subjektif / objektif | PPh / PPN

Tarif: progresif, proporsional, degresif, dan tetap. Sistem pemungutan: self
assessment, official assessment, withholding. Fungsi pajak: anggaran, mengatur,
pemerataan, stabilitas.

Penghasilan kena pajak per tahun (UU HPP) | Tarif PPh
Sampai Rp60 juta | 5%
Di atas Rp60 juta–Rp250 juta | 15%
Di atas Rp250 juta–Rp500 juta | 25%
Di atas Rp500 juta–Rp5 miliar | 30%
Di atas Rp5 miliar | 35%

Contoh: Lajang, penghasilan neto Rp154 juta, PTKP Rp54 juta. PKP = Rp100 juta.
PPh = 5% × 60 juta + 15% × 40 juta = 3 juta + 6 juta = Rp9 juta setahun.
PPN: tarif 12% untuk barang mewah; barang dan jasa lain efektif 11% karena
dihitung dari 11/12 harga jual (PMK 131/2024, tetap berlaku pada 2026).

Badan usaha dan manajemen

Badan usaha | Pemilik modal | Ciri
BUMN | Negara | Persero (mencari laba) dan Perum (pelayanan umum)
BUMD | Pemerintah daerah | Bank daerah, PDAM
BUMS | Swasta | Perseorangan, firma, CV, PT, yayasan
Koperasi | Anggota | Kekeluargaan, satu anggota satu suara

Sejak UU No. 16 Tahun 2025, pengaturan BUMN dijalankan Badan Pengaturan
BUMN (menggantikan Kementerian BUMN), sedangkan pengelolaan operasional
berada pada BPI Danantara.
Bidang manajemen: produksi, pemasaran (4P: product, price, place, promotion),
keuangan, personalia. Unsurnya man, money, material, machine, method, market.
Koperasi (UU No. 25 Tahun 1992): prinsip keanggotaan sukarela dan terbuka,
pengelolaan demokratis, SHU adil sebanding jasa usaha, balas jasa modal
terbatas, dan mandiri. Modal sendiri: simpanan pokok, simpanan wajib, cadangan,
hibah. Rapat anggota memegang kekuasaan tertinggi.
SHU jasa modal = simpanan anggota / total simpanan × bagian jasa
modal
SHU jasa anggota = transaksi anggota / total transaksi × bagian jasa
anggota

4. Ekonomi Internasional

Perdagangan internasional
Pendorong: perbedaan sumber daya, efisiensi, selera, dan teknologi. Manfaat:
devisa, pasar luas, spesialisasi, transfer teknologi.

Teori Inti
Keunggulan mutlak Memproduksi yang biaya mutlaknya lebih rendah (Smith)
Keunggulan Memproduksi yang biaya relatifnya lebih rendah komparatif (Ricardo)
Heckscher-Ohlin Mengekspor barang yang memakai faktor produksi melimpah
Negara Kain (unit) | Beras (unit) | Biaya 1 kain | Biaya 1 beras
A 10 | 20 | 2 beras | 0,5 kain
B 6 | 6 | 1 beras | 1 kain

Dari tabel output per jam kerja itu, A unggul mutlak pada keduanya. Namun A
unggul komparatif pada beras dan B pada kain, sehingga keduanya tetap untung
berdagang.

Kebijakan perdagangan
• Proteksi: tarif, kuota, larangan impor, subsidi, premi ekspor. Dumping: menjual
lebih murah di luar negeri.
• Alasan: melindungi industri baru, lapangan kerja, neraca. Risiko: harga tinggi,
pembalasan, inefisiensi.

Pembayaran dan kurs
Neraca pembayaran: transaksi berjalan, transaksi modal, transaksi finansial, dan
cadangan devisa. Sistem kurs: tetap, mengambang bebas, mengambang
terkendali. Depresiasi rupiah membuat ekspor lebih murah bagi pembeli asing
dan impor lebih mahal.
Menukar valas ke rupiah memakai kurs beli bank; membeli valas
memakai kurs jual
Contoh: Kurs beli Rp16.000, kurs jual Rp16.200. Menukar US$100 memperoleh
Rp1.600.000. Membeli US$100 membayar Rp1.620.000.

Kerja sama ekonomi internasional
Organisasi | Peran
ASEAN/MEA | Pasar tunggal kawasan
RCEP | Kerja sama dagang ASEAN dan mitra
WTO | Aturan perdagangan dunia
IMF | Stabilitas moneter dan pinjaman neraca pembayaran
Bank Dunia | Pembiayaan pembangunan
G20, APEC | Koordinasi ekonomi
BRICS | Kerja sama negara berkembang; Indonesia menjadi anggota sejak
Januari 2025

5. Akuntansi Keuangan Dasar

Persamaan dasar akuntansi
Akuntansi mencatat, menggolongkan, meringkas, dan melaporkan transaksi.
Pemakai internal: manajemen. Pemakai eksternal: investor, kreditur, pemerintah.
Harta = Utang + Modal
Harta = Utang + Modal awal + Pendapatan − Beban − Prive

Transaksi (ribu rupiah) | Kas | Perlengkapan | Utang | Modal
Setoran modal 10.000 | +10.000 | +10.000
Beli perlengkapan kredit 2.000 | +2.000 | +2.000
Terima pendapatan jasa 3.000 | +3.000 | +3.000
Bayar gaji 1.000 | −1.000 | −1.000
Bayar utang 500 | −500 | −500
Saldo | 11.500 | 2.000 | 1.500 | 12.000

Periksa: harta 13.500 = utang 1.500 + modal 12.000.

Debit, kredit, dan jurnal

Akun | Bertambah | Berkurang | Saldo normal
Harta | Debit | Kredit | Debit
Utang | Kredit | Debit | Kredit
Modal | Kredit | Debit | Kredit
Pendapatan | Kredit | Debit | Kredit
Beban dan prive | Debit | Kredit | Debit

Siklus akuntansi
Penyesuaian | Contoh
Perlengkapan terpakai | Beban perlengkapan (D), perlengkapan (K)
Penyusutan | Beban penyusutan (D), akumulasi penyusutan (K)
Beban dibayar di muka | Beban sewa (D), sewa dibayar di muka (K) untuk bagian yang
habis
Beban terutang | Beban gaji (D), utang gaji (K)
Penyusutan garis lurus = (harga perolehan − nilai sisa) / umur ekonomis

Laporan keuangan
Contoh: Memakai transaksi di atas, laba = 3.000 − 1.000 = 2.000. Modal akhir =
10.000 + 2.000 − 0 = 12.000, sama dengan saldo modal pada persamaan dasar.

Perusahaan dagang
Pembelian bersih = pembelian + ongkos angkut − retur − potongan
pembelian
HPP = persediaan awal + pembelian bersih − persediaan akhir
Laba kotor = penjualan bersih − HPP
Contoh: Persediaan awal 5.000, pembelian bersih 20.000, persediaan akhir 7.000,
penjualan bersih 30.000. HPP = 18.000 dan laba kotor = 12.000.
Syarat pembayaran 2/10, n/30: potongan 2% bila dibayar dalam 10 hari, batas
akhir 30 hari. FOB shipping point: ongkos kirim ditanggung pembeli; FOB
destination: ditanggung penjual.
Jurnal khusus: pembelian (kredit), penjualan (kredit), penerimaan kas, pengeluaran
kas.', 'TKA/Ekonomi/TKA_Ekonomi_Materi_Lengkap.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Mekanika' FROM mata_pelajaran WHERE nama_mapel = 'Fisika';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Mekanika', 'Gerak
GLBB: v = v0 + at
s = v0t + ½at²
v² = v0² + 2as
Parabola: x = v0 cos α t
y = v0 sin α t − ½gt²
Tinggi maks = v0² sin²α/2g
jarak maks = v0² sin 2α/g
Melingkar: v = ωR
as = v²/R
Fs = m v²/R

Hukum Newton
I: benda mempertahankan keadaannya jika ΣF = 0. II: ΣF = ma. III: aksi = reaksi
pada benda berbeda.
w = mg
gesek: fs ≤ μs N, fk = μk N
Gravitasi: F = G m1 m2/r²

Usaha, energi, momentum
W = F s cos θ
Ek = ½mv²
Ep = mgh
W = ΔEk
Energi mekanik tetap jika hanya gaya konservatif: Ek + Ep = konstan
p = mv
impuls F Δt = Δp
tumbukan: Σp sebelum = Σp sesudah
Koefisien restitusi e = −(v2'' − v1'')/(v2 − v1)

Rotasi dan elastisitas
τ = r F sin θ
Στ = Iα
L = Iω
Ek rotasi = ½Iω²
Hooke: F = kx
Ep pegas = ½kx²
Seimbang jika ΣF = 0 dan Στ = 0.', 'TKA/Fisika/TKA_Fisika_1_Mekanika.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Fluida dan Termodinamika' FROM mata_pelajaran WHERE nama_mapel = 'Fisika';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Fluida dan Termodinamika', 'Fluida statis
P = F/A
hidrostatis P = ρgh
Pascal: F1/A1 = F2/A2
Archimedes: Fa = ρ fluida · g · V tercelup

Fluida dinamis
Debit Q = Av
kontinuitas A1v1 = A2v2
Bernoulli: P + ½ρv² + ρgh = konstan

Suhu dan kalor
Q = m c ΔT
Q = mL
asas Black: Q lepas = Q terima
Muai panjang: ΔL = L0 α ΔT

Gas ideal
PV = nRT
Ek rata-rata = 3/2 kT

Termodinamika
Hukum I: Q = ΔU + W
isobarik W = PΔV
isokhorik W = 0
isotermik ΔU = 0
adiabatik Q = 0
Efisiensi mesin: η = W/Q1 = 1 − Q2/Q1
Carnot: η = 1 − T2/T1 (kelvin)', 'TKA/Fisika/TKA_Fisika_2_Fluida_dan_Termodinamika.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Getaran, Gelombang, dan Optik' FROM mata_pelajaran WHERE nama_mapel = 'Fisika';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Getaran, Gelombang, dan Optik', 'Getaran
Pegas: T = 2π√(m/k)
bandul: T = 2π√(l/g)
f = 1/T

Gelombang
v = λf
y = A sin(ωt − kx)
k = 2π/λ
Dawai: v = √(F/μ)
Gelombang dapat dipantulkan, dibiaskan, mengalami difraksi, interferensi, dan
(transversal) polarisasi.

Bunyi
Intensitas I = P/4πr²
taraf TI = 10 log(I/I0), I0 = 10⁻¹² W/m²
Doppler: fp = (v ± vp)/(v ∓ vs) × fs

Optik geometri
1/f = 1/s + 1/s''
M = |s''/s|
f = R/2
Cermin cekung dan lensa cembung: f positif. Cermin cembung dan lensa cekung: f
negatif.
Snellius: n1 sin θ1 = n2 sin θ2
lensa: P = 1/f (dioptri, f dalam meter)', 'TKA/Fisika/TKA_Fisika_3_Gelombang_dan_Optik.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Listrik dan Magnet' FROM mata_pelajaran WHERE nama_mapel = 'Fisika';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Listrik dan Magnet', 'Listrik statis
Coulomb: F = k q1q2/r²
E = kq/r²
V = kq/r
k = 9 × 10⁹
Kapasitor: C = Q/V
W = ½CV²

Listrik searah
I = Q/t
V = IR
R = ρl/A
P = VI = I²R
Seri: Rs = ΣR
paralel: 1/Rp = Σ1/R
Kirchhoff: ΣI masuk = ΣI keluar
Σε + ΣIR = 0 pada loop

Magnet dan induksi
Kawat lurus: B = μ0I/2πa
F = BIl sin θ
F = qvB sin θ
ε = −N dΦ/dt
Φ = BA cos θ
trafo: Vp/Vs = Np/Ns

Arus bolak-balik
Vef = Vm/√2
Z = √(R² + (XL − XC)²)
resonansi f = 1/(2π√(LC))', 'TKA/Fisika/TKA_Fisika_4_Listrik_dan_Magnet.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Fisika Modern' FROM mata_pelajaran WHERE nama_mapel = 'Fisika';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Fisika Modern', 'Relativitas khusus
γ = 1/√(1 − v²/c²)
dilatasi waktu t = γt0
kontraksi panjang L = L0/γ
E = mc²

Kuantum
Energi foton: E = hf
efek fotolistrik: Ek maks = hf − W0
de Broglie: λ = h/p
Elektron keluar hanya jika frekuensi melebihi frekuensi ambang; intensitas
menentukan jumlah elektron.

Model atom Bohr
En = −13,6/n² eV (hidrogen)

Inti
N = N0 (½)^(t/T)
E = Δm × 931,5 MeV
Alfa, beta, gamma; fisi membelah inti, fusi menggabungkan inti.', 'TKA/Fisika/TKA_Fisika_5_Fisika_Modern.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Geografi: Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'Geografi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Geografi: Materi Lengkap', '1. Dasar Geografi dan Fenomena Sehari-hari
2. Wilayah dan Lingkungan Sekitar
3. Proses yang Memengaruhi Lingkungan
4. Interaksi Alam dan Manusia di Indonesia
5. Mitigasi dan Adaptasi Bencana

1. Dasar Geografi dan Fenomena Sehari-hari

Konsep, prinsip, pendekatan
Geografi mempelajari persamaan dan perbedaan fenomena geosfer dengan sudut
pandang kelingkungan dan kewilayahan dalam konteks keruangan (Semlok 1988).
Objek materialnya lima geosfer: litosfer, atmosfer, hidrosfer, biosfer, antroposfer.
Objek formalnya cara pandang keruangan.

Konsep esensial | Contoh
Lokasi | Letak absolut (koordinat) dan relatif (terhadap sekitarnya)
Jarak | Jarak mutlak atau waktu tempuh
Keterjangkauan | Daerah pegunungan sulit dijangkau
Pola | Permukiman memanjang mengikuti sungai
Morfologi | Dataran rendah cocok untuk sawah
Aglomerasi | Kawasan industri berkumpul
Nilai kegunaan | Pantai untuk wisata
Interaksi/interdependensi | Desa memasok pangan ke kota
Diferensiasi area | Tiap wilayah memiliki ciri khas
Keterkaitan ruang | Hujan di hulu memicu banjir di hilir

• Prinsip: persebaran, interelasi, deskripsi, korologi.
• Pendekatan keruangan (pola, struktur, proses), kelingkungan/ekologi
(hubungan manusia dan lingkungan), kompleks wilayah (gabungan
antarwilayah).

Peta
Peta adalah gambaran permukaan bumi pada bidang datar yang diperkecil dengan
skala. Komponennya: judul, skala, orientasi, legenda, simbol, sumber dan tahun,
inset, garis astronomis.
Jarak sebenarnya = jarak peta × penyebut skala
Interval kontur: Ci = 1/2.000 × penyebut skala (meter)
Contoh: Jarak 4 cm pada skala 1 : 50.000 berarti 200.000 cm = 2 km. Interval
konturnya 25 m.
P2 = (d1 / d2) × P1 (skala peta dari jarak yang sama)
Contoh: Jarak A–B 6 cm pada skala 1 : 100.000 (P1), dan 12 cm pada peta kedua.
P2 = (6/12) × 100.000 = 50.000, jadi skala peta kedua 1 : 50.000.

Proyeksi | Baik untuk | Sifat
Azimutal (zenital) | Kutub | Bidang datar menyinggung bola
Silinder | Khatulistiwa | Distorsi membesar ke kutub
Kerucut | Lintang sedang | Bidang kerucut

Sifat proyeksi: konform (bentuk/sudut tetap), ekuivalen (luas tetap), ekuidistan
(jarak tetap).

Penginderaan jauh

Unsur interpretasi | Contoh
Rona/warna | Air jernih tampak gelap
Bentuk | Sekolah berbentuk I, L, atau U
Ukuran | Lapangan bola sekitar 100 × 70 m
Tekstur | Hutan kasar, rumput halus
Pola | Kebun teratur, hutan acak
Bayangan | Menara, tebing
Situs | Permukiman di tanggul alam
Asosiasi | Stasiun dengan rel; lapangan bola dengan gawang

Tahap interpretasi: deteksi, identifikasi, analisis, kesimpulan (konvergensi bukti).

Sistem Informasi Geografis
Data spasial berbentuk vektor (titik, garis, area) atau raster (piksel). Data atribut
menjelaskan ciri objek. Komponen SIG: perangkat keras, perangkat lunak, data,
manusia, metode.

2. Wilayah dan Lingkungan Sekitar

Karakteristik wilayah
• Wilayah formal (homogen): kesamaan ciri, misalnya kawasan pertanian.
• Wilayah fungsional (nodal): dihubungkan pusat dan daerah pengaruh,
misalnya Jabodetabek.
• Pusat pertumbuhan: teori kutub pertumbuhan (Perroux) dan tempat sentral
(Christaller) dengan hierarki K = 3 (pasar), K = 4 (lalu lintas), K = 7
(administrasi).

Dinamika kependudukan
Hasil SUPAS 2025 (BPS): penduduk Indonesia 284,67 juta jiwa; laju pertumbuhan
1,08% per tahun; TFR 2,13; rasio ketergantungan 45,05; 55,65% penduduk tinggal
di Pulau Jawa.
Pertumbuhan alami = L − M
Pertumbuhan total = (L − M) + (I − E)
CBR = L/P × 1.000; CDR = M/P × 1.000
Kepadatan aritmatik = jumlah penduduk / luas wilayah
Rasio jenis kelamin = laki-laki / perempuan × 100
Rasio ketergantungan = (usia 0–14 + usia 65 ke atas) / usia 15–64 × 100
Proyeksi geometrik: Pn = P0 (1 + r)n
Contoh: Usia 0–14: 300 orang; 15–64: 800; 65+: 100. Rasio = (300 + 100) / 800 ×
100 = 50. Artinya 100 penduduk produktif menanggung 50 nonproduktif.
Bonus demografi terjadi saat rasio ketergantungan di bawah 50. Manfaatnya diraih
jika pendidikan, kesehatan, dan lapangan kerja tersedia.

Mobilitas | Arti
Sirkuler | Komuter (harian) atau musiman, tanpa niat menetap
Urbanisasi | Desa ke kota
Transmigrasi | Dari pulau padat ke jarang penduduk
Ruralisasi | Kota ke desa
Imigrasi/emigrasi | Masuk/keluar negara

Teori Everett Lee: faktor daerah asal (pendorong), daerah tujuan (penarik),
rintangan antara, dan faktor pribadi.

Desa dan kota
Potensi desa meliputi fisik (tanah, air, iklim, ternak) dan nonfisik (gotong royong,
lembaga). Menurut perkembangan: swadaya, swakarya, swasembada.
Interaksi wilayah (Reilly/gravitasi): I = k × (P1 × P2) / d2
Titik henti dari kota kecil: D = d / (1 + √(P besar / P kecil))
Contoh: Kota A 40.000 jiwa dan B 10.000 jiwa berjarak 30 km. Titik henti dari B =
30 / (1 + √4) = 10 km.
Syarat interaksi (Ullman): komplementaritas, transferabilitas, dan tidak ada
kesempatan antara yang menghalangi.

Permasalahan kewilayahan
Urbanisasi berlebih, permukiman kumuh, alih fungsi lahan, kemacetan, sampah,
dan ketimpangan desa-kota. Solusinya tata ruang, transportasi umum,
pembangunan desa, dan ekonomi sirkular. UU No. 26 Tahun 2007 mengatur ruang
terbuka hijau minimal 30% luas kota.

3. Proses yang Memengaruhi Lingkungan

Litosfer
Tenaga endogen berasal dari dalam bumi: tektonisme, vulkanisme, seisme.
Tenaga eksogen dari luar: pelapukan, erosi, transportasi, sedimentasi, gerakan
massa.

Gejala | Penjelasan
Epirogenetik | Gerak lambat, wilayah luas. Positif: daratan turun; negatif: daratan naik
Orogenetik | Gerak lebih cepat, wilayah sempit; membentuk pegunungan
Vulkanisme | Intrusi (batolit, sill, dike) dan ekstrusi (lava, lahar, eflata)
Tipe gunung api | Perisai (landai), strato (kerucut, umum di Indonesia), maar (cekungan letusan)
Gempa | Tektonik, vulkanik, runtuhan; pusatnya hiposentrum, di permukaan episentrum

Jarak episentrum (Laska): Δ = {(S − P) − 1 menit} × 1.000 km

Batuan | Proses | Contoh
Beku | Pembekuan magma | Granit, andesit, basal, obsidian
Sedimen | Pengendapan dan pemadatan | Batu pasir, kapur, breksi, konglomerat
Metamorf | Perubahan suhu dan tekanan | Marmer, batu sabak, gneis

Pelapukan: fisika (suhu, es), kimia (larut, oksidasi), biologi (akar, organisme). Erosi:
air, angin (deflasi/korasi), laut (abrasi), gletser (eksarasi).

Tanah
Faktor pembentuk: iklim, organisme, topografi, bahan induk, waktu. Horizon tanah:
O (organik), A (humus), E (pencucian), B (penimbunan), C (bahan induk), R
(batuan).

Jenis | Ciri | Sebaran
Vulkanis (andosol) | Subur dari abu gunung api | Jawa, Bali, Sumatra
Aluvial | Endapan sungai, subur | Pantai utara Jawa
Gambut (organosol) | Asam, dari bahan organik | Kalimantan, Sumatra timur
Laterit/latosol | Merah, hara tercuci | Lampung, Kalimantan Barat
Litosol | Dangkal, berbatu | Nusa Tenggara, lereng terjal
Mediteran/kapur | Dari batuan gamping | Gunungkidul, Nusa Tenggara

Konservasi: terasering, contour farming, tumpang sari, reboisasi, penutup tanah.

Atmosfer
Suhu tempat (Braak): T = 26,3°C − 0,61 × h/100 (h dalam meter)
Contoh: Ketinggian 1.000 m: 26,3 − 6,1 = 20,2°C.
• Hujan: orografis (naik lereng), konveksi/zenital (pemanasan), frontal (pertemuan
massa udara).
• Angin lokal: darat-laut, lembah-gunung, fohn (Bahorok, Kumbang, Gending,
Brubu, Wambraw).

Klasifikasi iklim | Dasar
Matahari | Tropis (0–23,5°), subtropis (23,5–40°), sedang (40–66,5°), dingin (66,5–90°)
Köppen | Suhu dan hujan: A tropis, B kering, C sedang, D dingin, E kutub. Indonesia dominan Af, Am, Aw
Schmidt-Ferguson | Q = rata-rata bulan kering / bulan basah × 100%; basah > 100 mm, kering < 60 mm
Oldeman | Bulan basah berturut-turut (> 200 mm) untuk pertanian
Junghuhn | Ketinggian dan vegetasi: panas 0–700 m, sedang 700–1.500 m, sejuk 1.500–2.500 m, dingin > 2.500 m

El Niño memanaskan Pasifik tengah-timur sehingga Indonesia cenderung lebih
kering. La Niña sebaliknya membawa hujan lebih banyak. Perubahan iklim dipicu
gas rumah kaca (CO2, CH4, N2O).

Hidrosfer
• DAS adalah wilayah yang mengalirkan air hujan ke satu sungai utama; dibagi
hulu (konservasi), tengah, hilir.
• Pola aliran: dendritik, trellis, radial, rektangular, paralel, anular.
• Bentukan: V di hulu, meander di tengah, delta di hilir.
• Zona laut menurut kedalaman: litoral, neritik (0–200 m), batial (200–2.000 m),
abisal (> 2.000 m).

Biosfer
Faktor persebaran: iklim, tanah (edafik), relief, dan makhluk hidup. Bioma: hutan
hujan tropis, sabana, stepa, gurun, hutan gugur, taiga, tundra.
Konservasi in situ di habitat asli (taman nasional, cagar alam, suaka margasatwa);
ex situ di luar habitat (kebun raya, kebun binatang, penangkaran).

4. Interaksi Alam dan Manusia di Indonesia

Posisi strategis

Letak | Keterangan | Pengaruh
Astronomis | 6° LU–11° LS, 95°–141° BT | Iklim tropis, tiga zona waktu
Geografis | Antara Asia-Australia, Hindia-Pasifik | Jalur dagang, iklim muson, budaya beragam
Geologis | Pertemuan lempeng dan dua sirkum | Kaya mineral, rawan gempa dan gunung api

Selisih waktu = selisih bujur / 15°
Badan Informasi Geospasial mencatat 17.380 pulau (data 2024). Posisi silang
menguntungkan perdagangan (ALKI I, II, III), tetapi menuntut pengawasan
terhadap penyelundupan dan penangkapan ikan ilegal.

Potensi sumber daya alam

Sumber daya | Contoh sebaran
Minyak bumi | Riau, Cepu, Kalimantan Timur
Gas alam | Arun, Natuna, Tangguh, Bontang/Mahakam
Batu bara | Sumatra Selatan, Kalimantan
Nikel | Sulawesi Tenggara dan Tengah, Halmahera
Tembaga dan emas | Mimika (Papua Tengah), Sumbawa
Timah | Bangka Belitung
Bauksit | Bintan, Kalimantan Barat
Perikanan | Laut Arafura, Laut Banda, Natuna
Panas bumi | Kamojang, Dieng, Sarulla, Lahendong
Hutan dan perkebunan | Kalimantan, Papua; sawit Sumatra-Kalimantan

• Sumber daya terbarukan harus dijaga daya pulihnya; tak terbarukan perlu
dihemat dan disubstitusi.
• Prinsip: ekoefisiensi, reklamasi tambang, hilirisasi, AMDAL, dan pembangunan
berkelanjutan yang menyeimbangkan ekonomi, sosial, lingkungan.
• Ketahanan pangan, energi, dan industri bergantung pada pengelolaan yang adil
dan lestari.

Interaksi manusia dan lingkungan
Determinisme memandang alam menentukan manusia (Ratzel); posibilisme
memandang alam menyediakan pilihan (Vidal de la Blache). Contoh adaptasi:
rumah panggung, subak di Bali, sasi di Maluku.
Budaya wilayah juga dipengaruhi persebaran bahasa, agama, dan migrasi. Kerja
sama antarwilayah dan antarnegara terjadi karena perbedaan sumber daya.

5. Mitigasi dan Adaptasi Bencana

Mengapa Indonesia rawan
Indonesia memiliki 127 gunung api aktif menurut Badan Geologi. Penyebabnya
pertemuan Lempeng Eurasia, Indo-Australia, Pasifik, serta Lempeng Laut Filipina,
di jalur Cincin Api Pasifik.
Risiko = (Bahaya × Kerentanan) / Kapasitas

Jenis bencana

Bencana | Penyebab | Mitigasi
Gempa bumi | Pergeseran lempeng/sesar | Bangunan tahan gempa, simulasi; saat gempa: berlutut, lindungi kepala, berpegangan
Tsunami | Gempa dasar laut dangkal, longsor laut | Peringatan dini, mangrove, evakuasi ke tempat tinggi tanpa menunggu sirene bila gempa kuat atau lama
Erupsi | Aktivitas magma | Peta KRB, pemantauan, masker, patuhi radius bahaya
Longsor | Lereng terjal, hujan, vegetasi hilang | Terasering, drainase, pohon berakar dalam
Banjir | Hujan tinggi, resapan berkurang | Tata ruang, sumur resapan, normalisasi, hindari membuang sampah ke sungai
Kekeringan | Kemarau panjang | Panen air hujan, embung, tanaman hemat air
Kebakaran hutan | Pembukaan lahan, cuaca kering | Larangan bakar, sekat kanal gambut, patroli
Angin puting beliung | Awan kumulonimbus | Pangkas pohon rapuh, berlindung di bangunan kokoh

Status gunung api: Normal (I), Waspada (II), Siaga (III), Awas (IV).

Siklus penanggulangan
• Mitigasi struktural: tanggul, bangunan tahan gempa. Nonstruktural: aturan,
pendidikan, peta rawan, latihan.
• Adaptasi: kalender tanam baru, rumah panggung, diversifikasi pangan.
• Lembaga: BNPB/BPBD (koordinasi), BMKG (cuaca, gempa, tsunami), PVMBG
(gunung api, gerakan tanah), Basarnas (pencarian).
• Kearifan lokal: smong di Simeulue membantu warga menyelamatkan diri dari
tsunami 2004.', 'TKA/Geografi/TKA_Geografi_Materi_Lengkap.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Struktur Atom, Periodik, dan Ikatan' FROM mata_pelajaran WHERE nama_mapel = 'Kimia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Struktur Atom, Periodik, dan Ikatan', 'Atom
Proton (+) dan neutron di inti, elektron (−) di kulit. Z = proton, A = proton +
neutron.
Konfigurasi mengikuti Aufbau, Hund, dan larangan Pauli. Bilangan kuantum: n, l,
m, s.

Sifat periodik
Dalam satu periode ke kanan: jari-jari mengecil, energi ionisasi dan
keelektronegatifan cenderung naik. Ke bawah sebaliknya.

Ikatan
Ion: serah terima elektron (logam-nonlogam), titik leleh tinggi, leburan dan
larutannya menghantar listrik. Kovalen: pemakaian bersama; bisa polar atau
nonpolar. Koordinasi: pasangan elektron dari satu atom. Logam: lautan elektron.

Bentuk molekul dan gaya antarmolekul
CH4 tetrahedral, NH3 trigonal piramida, H2O bengkok, CO2 linear, BF3 trigonal
planar.
Ikatan hidrogen (H dengan F, O, N) lebih kuat daripada dipol-dipol dan gaya
London.', 'TKA/Kimia/TKA_Kimia_1_Atom_dan_Ikatan.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Stoikiometri' FROM mata_pelajaran WHERE nama_mapel = 'Kimia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Stoikiometri', 'Konsep mol
n = massa/Mr
partikel = n × 6,02 × 10²³
Gas STP: V = n × 22,4 L
PV = nRT
M = n/V
pengenceran: M1V1 = M2V2

Hukum dasar
Lavoisier (massa tetap), Proust (perbandingan tetap), Dalton (perbandingan
berganda), Gay-Lussac (volume), Avogadro.

Perhitungan reaksi
Setarakan, ubah ke mol, bandingkan mol/koefisien (terkecil = pereaksi pembatas),
lalu hitung hasil.
Contoh: 2H2 + O2 → 2H2O. 4 mol H2 dan 3 mol O2: H2 pembatas, air 4 mol.
Kadar = massa unsur/Mr × 100%
rumus molekul = (rumus empiris)ₙ', 'TKA/Kimia/TKA_Kimia_2_Stoikiometri.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Termokimia, Laju, dan Kesetimbangan' FROM mata_pelajaran WHERE nama_mapel = 'Kimia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Termokimia, Laju, dan Kesetimbangan', 'Termokimia
Eksoterm ΔH negatif, endoterm ΔH positif.
ΔH = ΣΔHf produk − ΣΔHf reaktan
ΔH = Σenergi ikatan putus − terbentuk
q = mcΔT
Hukum Hess: ΔH tidak bergantung jalannya reaksi.

Laju reaksi
v = k[A]ˣ[B]ʸ
orde total = x + y
Dipercepat oleh konsentrasi, luas permukaan, suhu, dan katalis (menurunkan
energi aktivasi).

Kesetimbangan
Kc = [produk]ᵏᵒᵉᶠ/[reaktan]ᵏᵒᵉᶠ
zat padat dan cair murni tidak ditulis
Kp = Kc (RT)^Δn
Le Chatelier: konsentrasi ditambah, bergeser menjauhinya; tekanan naik, ke
koefisien gas lebih kecil; suhu naik, ke arah endoterm. Katalis tidak menggeser.', 'TKA/Kimia/TKA_Kimia_3_Termokimia_Laju_Kesetimbangan.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Asam Basa, Hidrolisis, Penyangga, Koligatif' FROM mata_pelajaran WHERE nama_mapel = 'Kimia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Asam Basa, Hidrolisis, Penyangga, Koligatif', 'Asam basa
Arrhenius (H⁺/OH⁻), Bronsted-Lowry (donor/akseptor proton), Lewis
(akseptor/donor pasangan elektron).
pH = −log[H⁺]
pOH = −log[OH⁻]
pH + pOH = 14 (25 °C)
Asam lemah [H⁺] = √(Ka·M)
basa lemah [OH⁻] = √(Kb·M)

Penyangga dan hidrolisis
Penyangga asam: [H⁺] = Ka × mol asam/mol basa konjugasi
Garam dari asam lemah dan basa kuat: [OH⁻] = √(Kw/Ka × [anion])
(basa)
Garam dari asam kuat dan basa lemah: [H⁺] = √(Kw/Kb × [kation])
(asam)

Kelarutan
AxBy: Ksp = [A]ˣ[B]ʸ
Q > Ksp mengendap

Koligatif
ΔTb = m Kb i
ΔTf = m Kf i
π = MRTi', 'TKA/Kimia/TKA_Kimia_4_Larutan.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Redoks, Elektrokimia, dan Kimia Organik' FROM mata_pelajaran WHERE nama_mapel = 'Kimia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Redoks, Elektrokimia, dan Kimia Organik', 'Redoks dan sel
Oksidasi: biloks naik; reduksi: biloks turun. Sel Volta spontan, elektrolisis perlu
listrik. Di keduanya oksidasi di anode.
E°sel = E°katode − E°anode
w = (Ar/valensi) × It/96.500

Hidrokarbon
Alkana CₙH₂ₙ₊₂
alkena CₙH₂ₙ
alkuna CₙH₂ₙ₋₂

Gugus fungsi
Alkohol −OH, eter −O−, aldehid −CHO, keton −CO−, asam karboksilat −COOH,
ester −COO−, amina −NH2.
Isomer: rumus molekul sama, struktur berbeda. Reaksi: substitusi, adisi, eliminasi,
oksidasi.
Contoh: Alkohol primer teroksidasi menjadi aldehid lalu asam karboksilat; alkohol
sekunder menjadi keton.

Makromolekul
Karbohidrat (monosakarida, disakarida, polisakarida), protein (asam amino, ikatan
peptida), lemak (ester gliserol), polimer adisi dan kondensasi.', 'TKA/Kimia/TKA_Kimia_5_Redoks_dan_Organik.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Aljabar: Polinomial dan Matriks' FROM mata_pelajaran WHERE nama_mapel = 'Matematika Lanjut';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Aljabar: Polinomial dan Matriks', 'Polinomial
P(x) = aₙxⁿ + ... + a1x + a0
derajat = pangkat tertinggi
Teorema sisa: P(x) dibagi (x − k) bersisa P(k)
Teorema faktor: (x − k) faktor jika P(k) = 0
Pembagian dapat memakai cara bersusun atau Horner.
Contoh: P(x) = x³ − 2x + 1 dibagi (x − 2): sisa P(2) = 5.

Akar polinomial derajat tiga (ax³ + bx² + cx + d = 0)
x1 + x2 + x3 = −b/a
x1x2 + x1x3 + x2x3 = c/a
x1x2x3 = −d/a

Matriks
Ordo = baris × kolom. Penjumlahan harus berordo sama. AB terdefinisi jika kolom
A = baris B, dan umumnya AB ≠ BA. Transpose menukar baris dan kolom.
Matriks 2×2 [a b; c d]: det = ad − bc
invers = 1/det [d −b; −c a]
det(AB) = det A · det B
det(kA) = k² det A (ordo 2)
(AB)⁻¹ = B⁻¹A⁻¹
AX = B → X = A⁻¹B
XA = B → X = BA⁻¹
Matriks dengan det = 0 disebut singular dan tidak punya invers.', 'TKA/Matematika Lanjut/TKA_MatLanjut_1_Aljabar.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Geometri: Vektor, Lingkaran, Transformasi' FROM mata_pelajaran WHERE nama_mapel = 'Matematika Lanjut';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Geometri: Vektor, Lingkaran, Transformasi', 'Vektor
|a| = √(x² + y² + z²)
vektor satuan = a/|a|
Dot: a·b = x1x2 + y1y2 + z1z2 = |a||b| cos θ
Tegak lurus: a·b = 0
sejajar: a = k·b
Proyeksi vektor a pada b: (a·b/|b|²) b
Pembagian ruas AB dengan AP : PB = m : n → p = (m b + n a)/(m + n)

Lingkaran
(x − a)² + (y − b)² = r²
x² + y² + Ax + By + C = 0: pusat (−A/2, −B/2), r = √(A²/4 + B²/4 − C)
Garis singgung di (x1, y1) pada x² + y² = r²: x·x1 + y·y1 = r²
Gradien m: y = mx ± r√(1 + m²)

Transformasi dengan matriks
Refleksi sumbu X: [1 0; 0 −1]
sumbu Y: [−1 0; 0 1]
y = x: [0 1; 1 0]
Rotasi θ: [cos θ −sin θ; sin θ cos θ]
dilatasi k: [k 0; 0 k]
Komposisi T1 lalu T2 ditulis M2·M1. Luas bayangan = |det M| × luas semula.', 'TKA/Matematika Lanjut/TKA_MatLanjut_2_Geometri.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Kalkulus: Limit, Turunan, Integral' FROM mata_pelajaran WHERE nama_mapel = 'Matematika Lanjut';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Kalkulus: Limit, Turunan, Integral', 'Limit
Substitusi dulu; bentuk 0/0 difaktorkan atau dirasionalkan.
x→∞ fungsi rasional: bandingkan pangkat tertinggi
x→0: sin ax/bx = a/b
tan ax/bx = a/b
Contoh: lim (x→2) (x² − 4)/(x − 2) = 4.

Turunan
(xⁿ)'' = n xⁿ⁻¹
(uv)'' = u''v + uv''
(u/v)'' = (u''v − uv'')/v²
Rantai: f(u)'' = f''(u)·u''
(sin x)'' = cos x
(cos x)'' = −sin x
Gradien singgung m = f''(a). Naik jika f'' > 0, turun jika f'' < 0, stasioner jika f'' = 0. f''''
< 0 maksimum, f'''' > 0 minimum.

Integral
∫xⁿ dx = xⁿ⁺¹/(n+1) + C, n ≠ −1
∫[a,b] f(x) dx = F(b) − F(a)
Luas = ∫(atas − bawah) dx
volume putar sumbu X = π∫y² dx
Substitusi dan integral parsial: ∫u dv = uv − ∫v du.', 'TKA/Matematika Lanjut/TKA_MatLanjut_3_Kalkulus.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'PPKn (Pendidikan Pancasila): Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'PPKn';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'PPKn (Pendidikan Pancasila): Materi Lengkap', '1. Pancasila
2. UUD Negara Republik Indonesia Tahun 1945
3. Bhinneka Tunggal Ika
4. Komitmen terhadap NKRI

1. Pancasila

Perumusan Pancasila
Tokoh | Gagasan dasar negara
Moh. Yamin | Peri kebangsaan, peri kemanusiaan, peri ketuhanan, peri
kerakyatan, kesejahteraan rakyat
Soepomo | Negara integralistik: persatuan, kekeluargaan, keseimbangan lahir
batin, musyawarah, keadilan rakyat
Soekarno | Kebangsaan Indonesia, internasionalisme/perikemanusiaan,
mufakat/demokrasi, kesejahteraan sosial, ketuhanan yang
berkebudayaan
Piagam Jakarta memuat rumusan "Ketuhanan dengan kewajiban menjalankan
syariat Islam bagi pemeluk-pemeluknya". Pada 18 Agustus 1945 rumusan itu
diubah menjadi "Ketuhanan Yang Maha Esa" demi persatuan bangsa. Hari Lahir
Pancasila diperingati 1 Juni (Keppres No. 24 Tahun 2016).

Kedudukan dan fungsi

Kedudukan | Makna
Dasar negara | Landasan penyelenggaraan negara dan sumber segala sumber hukum negara
Pandangan hidup | Pedoman sikap dan perilaku sehari-hari
Ideologi negara | Cita-cita dan arah pembangunan bangsa
Kepribadian/identitas | Ciri khas yang membedakan dari bangsa lain
Perjanjian luhur | Kesepakatan para pendiri bangsa
Pemersatu bangsa | Titik temu keberagaman

Nilai Pancasila saling menjiwai dan membentuk kesatuan hierarkis piramidal: sila
pertama mendasari sila berikutnya (Notonagoro).

Pancasila sebagai ideologi terbuka
Ideologi terbuka nilai dasarnya tetap, tetapi penerapannya dapat berkembang. Ia
memuat dimensi realitas, idealitas, dan fleksibilitas (Alfian).
Contoh: Keadilan sosial (dasar) dijabarkan dalam UU jaminan sosial
(instrumental), lalu dijalankan sebagai pelayanan tanpa membedakan pasien
(praksis).
Batas keterbukaan: stabilitas nasional, larangan paham yang bertentangan
dengan Pancasila, dan perlunya konsensus untuk norma baru.

Aspek | Pancasila | Liberalisme | Komunisme
Individu | Seimbang antara hak pribadi dan sosial | Kebebasan individu utama | Kolektif/partai utama
Agama | Negara berketuhanan, menjamin beribadah | Urusan pribadi | Cenderung menolak
Ekonomi | Asas kekeluargaan | Pasar bebas | Alat produksi milik bersama/negara

Penerapan tiap sila

Sila | Contoh penerapan
1 | Menghormati ibadah orang lain, tidak memaksakan agama
2 | Menolong korban bencana, menolak perundungan
3 | Mengutamakan kepentingan bangsa, bangga berbahasa Indonesia
4 | Bermusyawarah, menerima hasil keputusan
5 | Bersikap adil, tidak boros, menghargai karya orang lain

Identitas nasional
Identitas nasional adalah ciri khas bangsa. UUD 1945 mengaturnya: bendera
Merah Putih (Pasal 35), bahasa Indonesia (36), Garuda Pancasila dengan
semboyan Bhinneka Tunggal Ika (36A), dan lagu Indonesia Raya (36B). Aturan
rincinya ada dalam UU No. 24 Tahun 2009.

HAM dalam Pancasila
HAM bersifat hakiki, universal, tidak dapat dicabut, dan tidak dapat dibagi.
Indonesia memandang hak selalu disertai kewajiban menghormati hak orang lain.

Demokrasi Pancasila
Demokrasi Pancasila dijiwai kelima sila, mengutamakan musyawarah, dan
menyeimbangkan kebebasan dengan tanggung jawab. Prinsipnya: kedaulatan
rakyat, negara hukum, pembagian kekuasaan, pemilu yang bebas, peradilan
merdeka, dan perlindungan HAM.

2. UUD Negara Republik Indonesia Tahun 1945

Pembukaan dan isi

Alinea | Pokok isi
I | Kemerdekaan hak segala bangsa; penjajahan harus dihapuskan
II | Perjuangan sampai ke pintu gerbang kemerdekaan; cita-cita negara merdeka, bersatu, berdaulat, adil, makmur
III | Kemerdekaan atas berkat rahmat Allah dan keinginan luhur
IV | Tujuan negara, bentuk negara, dan dasar negara Pancasila

Tujuan negara: melindungi segenap bangsa dan tumpah darah, memajukan
kesejahteraan umum, mencerdaskan kehidupan bangsa, dan ikut melaksanakan
ketertiban dunia.
UUD 1945 diamendemen empat kali (1999, 2000, 2001, 2002). Kesepakatan
dasarnya: tidak mengubah Pembukaan, mempertahankan NKRI, mempertegas
sistem presidensial, memindahkan hal normatif dari Penjelasan ke pasal, dan
memakai cara adendum.
Perubahan pasal (Pasal 37): usul minimal 1/3 anggota MPR
Sidang dihadiri minimal 2/3 anggota; disetujui 50% + 1 seluruh anggota
Bentuk NKRI tidak dapat diubah

Tata urutan peraturan
• Lex superior derogat legi inferiori: aturan lebih tinggi mengesampingkan yang
lebih rendah.
• Lex specialis derogat legi generali: aturan khusus mengesampingkan yang
umum.
• Lex posterior derogat legi priori: aturan baru mengesampingkan yang lama.
• Perppu ditetapkan Presiden dalam kegentingan memaksa dan harus disetujui
DPR pada masa sidang berikutnya (Pasal 22).

Lembaga negara

Lembaga | Wewenang pokok
MPR | Mengubah dan menetapkan UUD; melantik Presiden/Wapres; memberhentikan menurut UUD (Pasal 3)
DPR | Fungsi legislasi, anggaran, pengawasan; hak interpelasi, angket, menyatakan pendapat (Pasal 20A)
DPD | Mengajukan dan membahas RUU terkait otonomi daerah; pengawasan tertentu (Pasal 22D)
Presiden | Kekuasaan pemerintahan; mengajukan RUU; menetapkan PP; panglima tertinggi; grasi, amnesti, abolisi, rehabilitasi
MA | Kasasi; menguji peraturan di bawah UU terhadap UU (Pasal 24A)
MK | Menguji UU terhadap UUD; sengketa kewenangan lembaga; pembubaran partai; perselisihan hasil pemilu; pendapat DPR tentang dugaan pelanggaran Presiden (Pasal 24C)
KY | Mengusulkan hakim agung; menjaga kehormatan hakim (Pasal 24B)
BPK | Memeriksa pengelolaan keuangan negara secara bebas dan mandiri (Pasal 23E)

Grasi dan rehabilitasi memperhatikan pertimbangan MA; amnesti dan abolisi
memperhatikan pertimbangan DPR (Pasal 14).

Pasal penting

Pasal | Isi
1 | Negara kesatuan berbentuk republik; kedaulatan di tangan rakyat; negara hukum
7 | Masa jabatan Presiden 5 tahun, paling banyak dua kali
18 | Pembagian daerah dan otonomi
26–28 | Warga negara; persamaan di hadapan hukum; hak bekerja; bela negara; kebebasan berserikat
28A–28J | Hak asasi manusia
29 | Ketuhanan Yang Maha Esa dan kebebasan beragama
30 | Pertahanan dan keamanan negara
31–32 | Pendidikan (anggaran minimal 20%) dan kebudayaan
33–34 | Perekonomian asas kekeluargaan; fakir miskin dan jaminan sosial

Penegakan dan perlindungan hukum
Lawrence Friedman menyebut tiga unsur sistem hukum: struktur (aparat),
substansi (aturan), dan budaya hukum. Soerjono Soekanto menambahkan sarana
dan masyarakat sebagai faktor penegakan.
Penegak hukum | Tugas
Polri | Keamanan dan ketertiban, penyelidikan, penyidikan
Kejaksaan | Penuntutan dan pelaksanaan putusan pidana
Hakim | Memeriksa dan memutus perkara
Advokat | Memberi jasa dan bantuan hukum
KPK | Pencegahan dan pemberantasan korupsi
Pembaruan: sejak 2 Januari 2026 berlaku KUHP nasional (UU No. 1 Tahun 2023)
dan KUHAP baru (UU No. 20 Tahun 2025), menggantikan KUHP peninggalan
kolonial dan KUHAP 1981.
Hukum publik mengatur hubungan warga dengan negara (tata negara, pidana,
administrasi). Hukum privat mengatur hubungan antarwarga (perdata, dagang).

Perlindungan HAM
• Dasar: UUD Pasal 28A–28J, UU No. 39 Tahun 1999 (HAM), UU No. 26 Tahun 2000
(Pengadilan HAM).
• Pelanggaran HAM berat menurut UU No. 26 Tahun 2000: genosida dan
kejahatan terhadap kemanusiaan.
• Lembaga: Komnas HAM, Komnas Perempuan, KPAI, LPSK, Pengadilan HAM.
• Hak yang tidak dapat dikurangi dalam keadaan apa pun (Pasal 28I): hidup, tidak
disiksa, beragama, kemerdekaan pikiran, tidak diperbudak, diakui sebagai
pribadi di hadapan hukum, tidak dituntut atas hukum yang berlaku surut.
Pembatasan HAM hanya boleh melalui undang-undang untuk menghormati hak
orang lain, moral, agama, keamanan, dan ketertiban umum (Pasal 28J).

Hubungan pusat dan daerah

Asas | Arti
Desentralisasi | Penyerahan urusan pemerintahan kepada daerah otonom
Dekonsentrasi | Pelimpahan wewenang kepada gubernur sebagai wakil pusat atau instansi vertikal
Tugas pembantuan | Penugasan pusat kepada daerah untuk urusan tertentu

Pelayanan dasar: pendidikan, kesehatan, pekerjaan umum, perumahan, ketertiban
umum, dan sosial. Daerah khusus/istimewa: Aceh, DI Yogyakarta, Jakarta, dan
Papua. Indonesia kini memiliki 38 provinsi.

3. Bhinneka Tunggal Ika

Makna dan keberagaman
Semboyan ini berasal dari Kitab Sutasoma karya Mpu Tantular pada masa
Majapahit. Artinya berbeda-beda tetapi tetap satu. Keberagaman Indonesia
meliputi suku, agama, ras, antargolongan, bahasa, dan budaya; penyebabnya
letak strategis, kondisi kepulauan, perbedaan alam, dan sikap terbuka terhadap
pengaruh luar.

Integrasi nasional
Integrasi nasional menyatukan bagian-bagian berbeda menjadi satu bangsa.

Dimensi | Arti
Vertikal | Menyatukan pemerintah dengan rakyat atau elite dengan massa
Horizontal | Menyatukan antarkelompok dan antarwilayah

• Pendorong: rasa senasib, ideologi Pancasila, bahasa Indonesia, cinta tanah air,
semangat gotong royong.
• Penghambat: ketimpangan pembangunan, etnosentrisme, primordialisme
sempit, dan intervensi asing.
• Upaya: pemerataan, keadilan hukum, dialog, pendidikan multikultural, dan
komunikasi digital yang sehat.

Kebinekaan sebagai modal sosial
Modal sosial terdiri atas kepercayaan (trust), norma, dan jaringan. Bonding
mengikat orang dalam kelompok yang sama; bridging menghubungkan kelompok
berbeda. Kebinekaan bernilai bila bridging kuat.
Contoh: Pela gandong di Maluku, ngayah di Bali, dan sambatan di Jawa
mempertemukan warga lintas latar dalam kerja bersama.

Harmoni dan ancamannya

Ancaman | Penanggulangan
Intoleransi dan radikalisme | Moderasi, dialog antariman, penegakan hukum
Diskriminasi | Kebijakan setara (UU No. 40 Tahun 2008)
Hoaks dan ujaran kebencian | Literasi digital, cek fakta, pelaporan
Separatisme | Pembangunan adil, pendekatan dialogis dan hukum
Kesenjangan ekonomi | Pemerataan dan perlindungan sosial

Toleransi berarti menghargai perbedaan tanpa harus mencampurkan keyakinan.
Musyawarah dipakai untuk menyelesaikan konflik dengan mengutamakan
kepentingan bersama.

4. Komitmen terhadap NKRI

Warga negara
UU No. 12 Tahun 2006 mengatur kewarganegaraan. Asasnya:
• Ius sanguinis: berdasarkan keturunan; ius soli secara terbatas: tempat lahir,
untuk anak tertentu.
• Kewarganegaraan tunggal; kewarganegaraan ganda terbatas bagi anak sampai
usia 18 tahun, dengan waktu memilih paling lambat 3 tahun sesudahnya.
• Apatride berarti tanpa kewarganegaraan; bipatride berarti berkewarganegaraan
ganda.

Hak | Kewajiban
Pekerjaan dan penghidupan layak (27 ayat 2) | Menjunjung hukum dan pemerintahan (27 ayat 1)
Pendidikan (31 ayat 1) | Mengikuti pendidikan dasar (31 ayat 2)
Ikut bela negara (27 ayat 3) | Ikut bela negara (27 ayat 3)
Beragama dan beribadah (29) | Menghormati HAM orang lain (28J)
Berserikat dan berpendapat (28E) | Membayar pajak menurut UU (23A)

Pelanggaran hak terjadi ketika hak seseorang tidak terpenuhi; pengingkaran
kewajiban terjadi ketika seseorang tidak menjalankan kewajibannya.

Wilayah negara
Deklarasi Djuanda (13 Desember 1957) menetapkan laut antarpulau sebagai
bagian wilayah Indonesia. Prinsip negara kepulauan diakui dalam UNCLOS 1982,
yang diratifikasi lewat UU No. 17 Tahun 1985.

Wawasan Nusantara dan ketahanan nasional
Wawasan Nusantara adalah cara pandang bangsa tentang diri dan lingkungannya
sebagai satu kesatuan politik, ekonomi, sosial budaya, dan pertahanan keamanan.
Ketahanan nasional adalah kondisi dinamis bangsa menghadapi ancaman,
berdasarkan Astagatra:
• Trigatra (alamiah): geografi, kekayaan alam, kependudukan.
• Pancagatra (sosial): ideologi, politik, ekonomi, sosial budaya, pertahanan
keamanan.

Sistem pertahanan
Sistem pertahanan dan keamanan rakyat semesta (sishankamrata) melibatkan
seluruh warga, wilayah, dan sumber daya (Pasal 30 UUD; UU No. 3 Tahun 2002; UU
No. 23 Tahun 2019).
Cirinya kerakyatan, kesemestaan, dan kewilayahan. TNI menjalankan operasi
militer untuk perang dan operasi militer selain perang; UU No. 3 Tahun 2025
memperluas operasi selain perang dari 14 menjadi 16 tugas. Polri menjaga
keamanan dan ketertiban masyarakat.

Ancaman | Contoh
Militer | Agresi, pelanggaran wilayah, spionase, sabotase, teror bersenjata
Nonmiliter | Ideologi asing, ketergantungan ekonomi, budaya konsumtif, disinformasi
Hibrida/siber | Peretasan infrastruktur, operasi informasi

Nilai bela negara: cinta tanah air, sadar berbangsa dan bernegara, setia pada
Pancasila, rela berkorban, dan kemampuan awal bela negara.

Demokrasi di Indonesia

Masa | Tahun | Ciri
Awal kemerdekaan dan parlementer | 1945–1959 | Kabinet bertanggung jawab ke parlemen dan sering berganti; Pemilu 1955
Demokrasi Terpimpin | 1959–1966 | Kekuasaan terpusat pada Presiden
Orde Baru | 1966–1998 | Stabilitas dan pembangunan; kebebasan politik dibatasi
Reformasi | 1998–kini | Pemilu multipartai, pers bebas, pemilihan langsung, MK

Asas pemilu: langsung, umum, bebas, rahasia, jujur, dan adil. Penyelenggaranya
KPU, Bawaslu, dan DKPP. Partisipasi warga tidak hanya memilih, tetapi juga
mengawasi, menyampaikan aspirasi, dan berorganisasi.
Sistem presidensial: Presiden adalah kepala negara dan pemerintahan, menteri
bertanggung jawab kepada Presiden, dan Presiden tidak dapat membubarkan DPR
(Pasal 7C).

Peran Indonesia dalam perdamaian dunia
Politik luar negeri Indonesia bebas aktif (UU No. 37 Tahun 1999): bebas
menentukan sikap, aktif menyumbang perdamaian.

Peran | Keterangan
Konferensi Asia Afrika 1955 | Bandung; menghasilkan Dasasila Bandung
Gerakan Non-Blok 1961 | Indonesia salah satu pendiri; tuan rumah KTT 1992
ASEAN 1967 | Pendiri melalui Deklarasi Bangkok; wakil Indonesia Adam Malik
Pasukan Garuda | Dikirim sejak 1957 (Mesir) untuk misi PBB
G20 | Anggota; memegang presidensi 2022

Perjanjian internasional dibuat melalui perundingan, penandatanganan, dan
ratifikasi. Perwakilan diplomatik mengurus hubungan politik; konsuler mengurus
ekonomi, budaya, dan warga.', 'TKA/PPKn/TKA_PPKn_Materi_Lengkap.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Sejarah: Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'Sejarah';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Sejarah: Materi Lengkap', '1. Pengantar Ilmu Sejarah
2. Kerajaan Hindu-Buddha dan Islam
3. Perlawanan terhadap Bangsa Eropa
4. Pergerakan Nasional sampai Proklamasi
5. Revolusi Kemerdekaan sampai Demokrasi Terpimpin
6. Orde Baru sampai Reformasi

1. Pengantar Ilmu Sejarah

Pengertian dan unsur
Sejarah (Arab: syajaratun, pohon) mempelajari kehidupan manusia pada masa lalu
beserta perubahannya. Unsurnya manusia, ruang, dan waktu. Kuntowijoyo
membedakan sejarah sebagai peristiwa (terjadi sekali), kisah (rekonstruksi, bisa
subjektif), ilmu (memakai metode), dan seni (imajinasi serta gaya bahasa).

Cara berpikir sejarah

Konsep | Arti dan contoh
Kausalitas | Hubungan sebab akibat: jatuhnya Konstantinopel 1453 ikut mendorong penjelajahan samudra
Perubahan | Kondisi berbeda: Hindia Belanda menjadi Republik Indonesia
Kesinambungan | Unsur lama berlanjut: wayang dipakai pada masa Islam
Perulangan | Pola serupa terjadi lagi, misalnya krisis ekonomi mendahului pergantian kekuasaan
Kronologi | Urutan peristiwa menurut waktu; mencegah anakronisme
Periodisasi | Pembabakan waktu berdasarkan ciri tertentu

Sumber sejarah
• Primer: dari pelaku, saksi, atau zaman peristiwa, misalnya prasasti dan arsip.
Sekunder: ditulis sesudahnya oleh bukan saksi. Tersier: rangkuman seperti
ensiklopedia.
• Menurut bentuk: tertulis, lisan, benda (artefak), audiovisual.

Metode penelitian sejarah
Pemilihan topik mendahului keempat langkah itu. Kritik eksternal menguji
keaslian bahan; kritik internal menguji kebenaran isi. Interpretasi dapat berupa
analisis (menguraikan) atau sintesis (menyatukan).

Historiografi | Ciri
Tradisional | Istanasentris, magis-religius, contohnya Babad Tanah Jawi
Kolonial | Eropasentris/Neerlandosentris
Nasional | Indonesiasentris, memakai pendekatan multidimensi

Sejarah dalam kehidupan sehari-hari
Guna sejarah: edukatif, inspiratif, rekreatif, dan instruktif. Jejaknya ada pada nama
tempat, makanan, bahasa serapan, bangunan, dan tradisi lokal.

2. Kerajaan Hindu-Buddha dan Islam

Teori masuknya Hindu-Buddha

Teori | Tokoh | Inti
Brahmana | J.C. van Leur | Brahmana diundang penguasa setempat; dianggap kuat karena menguasai Sanskerta dan Weda
Ksatria | C.C. Berg, Mookerji | Prajurit India mendirikan koloni
Waisya | N.J. Krom | Pedagang menetap dan menikah
Sudra | von Faber | Budak atau buangan mencari kehidupan baru
Arus balik | F.D.K. Bosch | Orang Nusantara belajar ke India lalu menyebarkannya
No | Kerajaan | Masa | Hal penting
1 | Kutai | abad 4–5 | Tujuh yupa; Raja Mulawarman bersedekah sapi
2 | Tarumanegara | abad 5–7 | Purnawarman; Prasasti Ciaruteun, Tugu (penggalian Gomati)
3 | Sriwijaya | abad 7–13 | Maritim, pusat belajar Buddha; Prasasti Kedukan Bukit; Balaputradewa
4 | Melayu (Jambi) | abad 7–14 | Kompleks Muaro Jambi; jalur dagang Batanghari
5 | Kalingga (Holing) | abad 6–7 | Ratu Sima yang terkenal tegas dan adil
6 | Mataram Kuno | abad 8–10 | Wangsa Sanjaya dan Syailendra; Borobudur, Prambanan
7 | Kediri | abad 11–13 | Jayabaya; sastra Bharatayuddha
8 | Singasari | 1222–1292 | Ken Arok; Kertanegara, Ekspedisi Pamalayu
9 | Majapahit | 1293–awal abad 16 | Raden Wijaya; puncak pada Hayam Wuruk dan Gajah Mada
10 | Bali Kuno | abad 10–14 | Dinasti Warmadewa; Udayana
11 | Sunda/Pajajaran | sampai 1579 | Sri Baduga; Prasasti Batutulis

Kehidupan masa Hindu-Buddha
• Politik: dari kepala suku menjadi raja turun-temurun; konsep dewaraja.
• Ekonomi: agraris di pedalaman Jawa; maritim di Selat Malaka (Sriwijaya).
Majapahit memadukan keduanya.
• Sosial: pembagian kasta dikenal, tetapi tidak seketat India.
• Budaya: candi, aksara Pallawa, sastra, wayang. Akulturasi tampak pada candi
berbentuk punden berundak.

Aspek candi | Jawa Tengah | Jawa Timur
Bentuk | Tambun | Ramping
Bahan utama | Batu andesit | Bata merah (banyak)
Puncak | Ratna atau stupa | Kubus
Arah hadap | Umumnya timur | Umumnya barat

Karya sastra: Arjunawiwaha karya Mpu Kanwa (masa Airlangga), Bharatayuddha
karya Mpu Sedah dan Mpu Panuluh (Kediri), serta Negarakertagama karya Mpu
Prapanca dan Sutasoma karya Mpu Tantular (Majapahit).

Teori masuknya Islam

Teori | Tokoh | Dasar
Gujarat (abad 13) | Snouck Hurgronje, Pijnappel | Corak nisan Sultan Malik as-Saleh mirip Cambay
Makkah/Arab (abad 7) | Hamka | Berita Cina tentang permukiman Arab di pantai barat Sumatra
Persia (abad 13) | Hoesein Djajadiningrat | Peringatan 10 Muharam/Tabut
Cina | Slamet Muljana dan lain-lain | Peran muslim Tionghoa, corak masjid Demak

Saluran penyebaran: perdagangan, perkawinan, tasawuf, pendidikan (pesantren),
kesenian, dan politik. Islam mudah diterima karena syaratnya sederhana, tidak
mengenal kasta, dan disebarkan secara damai.

No | Kerajaan | Hal penting
1 | Samudra Pasai | Sultan Malik as-Saleh (wafat 1297); mata uang dirham
2 | Aceh | Puncak pada Sultan Iskandar Muda (1607–1636); melawan Portugis
3 | Demak | Raden Patah; Pati Unus menyerang Malaka 1513; Sultan Trenggana
4 | Pajang | Jaka Tingkir (Hadiwijaya)
5 | Mataram Islam | Sultan Agung menyerang Batavia 1628 dan 1629; kalender Jawa-Islam
6 | Banten | Sultan Ageng Tirtayasa; pelabuhan lada
7 | Cirebon | Sunan Gunung Jati
8 | Gowa-Tallo | Sultan Hasanuddin; Perjanjian Bongaya 1667
9 | Ternate dan Tidore | Rempah; Sultan Baabullah, Sultan Nuku
10 | Banjar | Sultan Suriansyah; lada
11 | Buton | Hukum Martabat Tujuh
12 | Malaka | Pusat dagang; jatuh ke Portugis 1511

Peninggalan akulturatif: Masjid Demak dan Menara Kudus (atap tumpang, bentuk
candi), wayang, kaligrafi, Sekaten, aksara Jawi/pegon, dan sastra seperti hikayat,
suluk, babad.

3. Perlawanan terhadap Bangsa Eropa

Latar kedatangan
Penyebabnya: Konstantinopel dikuasai Turki Usmani (1453), semboyan Gold,
Glory, Gospel, kemajuan navigasi, serta tingginya harga rempah.

VOC dan pemerintahan kolonial
VOC memiliki hak oktroi: monopoli, membuat perjanjian, memiliki tentara,
mencetak uang, dan mendirikan benteng. VOC dibubarkan 31 Desember 1799
karena korupsi, utang, dan biaya perang.

Kebijakan | Masa | Isi dan dampak
Daendels | 1808–1811 | Jalan Raya Pos Anyer–Panarukan, kerja paksa, pertahanan Jawa
Raffles | 1811–1816 | Sewa tanah (landrent), menulis The History of Java
Tanam Paksa | 1830–1870 | Van den Bosch; seperlima tanah untuk tanaman ekspor; praktiknya melampaui aturan
Politik Pintu Terbuka | mulai 1870 | UU Agraria 1870; modal swasta dan perkebunan berkembang
Politik Etis | mulai 1901 | Irigasi, edukasi, emigrasi; melahirkan golongan terpelajar

Kritik terhadap Tanam Paksa datang dari Douwes Dekker (Max Havelaar) dan
Baron van Hoëvell. Van Deventer menulis "Een Eereschuld" (Utang Kehormatan)
pada 1899.

Perlawanan di berbagai daerah

No | Perlawanan | Tahun | Tokoh dan catatan
1 | Maluku (Saparua) | 1817 | Pattimura, Christina Martha Tiahahu; Benteng Duurstede
2 | Perang Padri | 1803–1838 | Tuanku Imam Bonjol; awalnya kaum Padri dan Adat, lalu melawan Belanda
3 | Perang Diponegoro | 1825–1830 | Gerilya; Belanda memakai Benteng Stelsel
4 | Bali | 1846–1849 | I Gusti Ketut Jelantik; hak tawan karang, puputan
5 | Banjar | 1859–1905 | Pangeran Antasari
6 | Aceh | 1873–awal abad 20 | Teuku Umar, Cut Nyak Dien; nasihat Snouck Hurgronje
7 | Batak | 1878–1907 | Sisingamangaraja XII
8 | Makassar | 1666–1669 | Sultan Hasanuddin
9 | Ternate, Tidore | abad 16, 18–19 | Baabullah mengusir Portugis 1575; Nuku melawan Belanda
10 | Banten, Batavia | abad 17 | Sultan Ageng Tirtayasa; serangan Sultan Agung

Ciri sebelum abad ke-20: kedaerahan, bersenjata, bergantung pada pemimpin
karismatik, dan mudah dipecah dengan devide et impera. Setelah 1908: nasional,
terorganisasi, memakai jalur politik.

4. Pergerakan Nasional sampai Proklamasi

Garis waktu
Faktor dari dalam: penderitaan rakyat, kaum terpelajar, kenangan kejayaan masa
lalu. Faktor dari luar: kemenangan Jepang atas Rusia (1905), gerakan Turki Muda,
serta masuknya paham nasionalisme, demokrasi, dan sosialisme.

Organisasi pergerakan

Organisasi | Tahun | Tokoh dan ciri
Budi Utomo | 1908 | dr. Soetomo; gagasan dr. Wahidin; pendidikan dan budaya
Sarekat Islam | 1911–12 | Berawal dari SDI Haji Samanhudi; H.O.S. Tjokroaminoto; massa besar
Indische Partij | 1912 | Tiga Serangkai; partai politik pertama yang menuntut kemerdekaan
Muhammadiyah | 1912 | K.H. Ahmad Dahlan; pendidikan, sosial, keagamaan
Taman Siswa | 1922 | Ki Hajar Dewantara
NU | 1926 | K.H. Hasyim Asy''ari
Perhimpunan Indonesia | 1925 (nama baru) | Moh. Hatta; Manifesto Politik di Belanda
PKI | 1920 | Berasal dari ISDV; pemberontakan 1926–1927 gagal
PNI | 1927 | Soekarno; nonkooperasi; pleidoi "Indonesia Menggugat"
Parindra | 1935 | dr. Soetomo; kooperatif
GAPI | 1939 | Tuntutan "Indonesia Berparlemen"

Gerakan perempuan tumbuh lewat R.A. Kartini, Dewi Sartika, dan Kongres
Perempuan I (22 Desember 1928).

Sumpah Pemuda
Kongres Pemuda II (27–28 Oktober 1928) dipimpin Soegondo Djojopoespito.
Hasilnya ikrar satu tanah air, satu bangsa, dan menjunjung bahasa persatuan
Indonesia. Lagu Indonesia Raya karya W.R. Supratman diperdengarkan pertama
kali.

Pendudukan Jepang (1942–1945)
Belanda menyerah tanpa syarat di Kalijati pada 8 Maret 1942. Wilayah dibagi
untuk Angkatan Darat ke-16 (Jawa-Madura), Angkatan Darat ke-25 (Sumatra), dan
Angkatan Laut (Indonesia timur).

Bidang | Kebijakan
Propaganda | Gerakan 3A, Putera (Empat Serangkai), Jawa Hokokai
Militer | Seinendan, Keibodan, Heiho, PETA
Ekonomi | Serah padi, romusha, ekonomi perang
Budaya | Larangan bahasa Belanda, perluasan bahasa Indonesia, seikerei

Perlawanan: Cot Plieng (Aceh), Singaparna (K.H. Zainal Mustafa, 1944), dan PETA
Blitar (Supriyadi, Februari 1945).

Menuju proklamasi
Golongan muda (Sukarni, Wikana, Chaerul Saleh) mendesak proklamasi segera
tanpa PPKI. Golongan tua memilih menghindari pertumpahan darah. Naskah
disusun di rumah Laksamana Maeda oleh Soekarno, Hatta, dan Achmad Soebardjo,
lalu diketik Sayuti Melik.
• Makna: puncak perjuangan, lahirnya negara merdeka, dan awal tatanan hukum
nasional.
• Penyebaran: Radio Domei, surat kabar, pamflet, utusan daerah.

Sidang PPKI | Hasil
18 Agustus | Mengesahkan UUD 1945, memilih Soekarno-Hatta, membentuk Komite Nasional
19 Agustus | Menetapkan 8 provinsi dan kementerian
22 Agustus | Membentuk KNIP, PNI, dan BKR

5. Revolusi Kemerdekaan sampai Demokrasi
Terpimpin

Perjuangan bersenjata

Peristiwa | Catatan
Surabaya, 10 November 1945 | Dipicu tewasnya Mallaby dan ultimatum Inggris; Bung Tomo; kini Hari Pahlawan
Ambarawa, Desember 1945 | Kolonel Soedirman; siasat Supit Urang; Hari Juang TNI AD (15 Desember)
Bandung Lautan Api, Maret 1946 | Kota dibumihanguskan sebelum ditinggalkan
Medan Area, 1945–1946 | Melawan Sekutu dan NICA
Puputan Margarana, November 1946 | I Gusti Ngurah Rai
Agresi Militer I, Juli 1947 | Belanda melanggar Linggajati
Agresi Militer II, 19 Desember 1948 | Yogyakarta diduduki; PDRI dipimpin Sjafruddin Prawiranegara
Serangan Umum 1 Maret 1949 | Membuktikan TNI masih ada; menduduki Yogyakarta enam jam

Perjuangan diplomasi

Perundingan | Waktu | Hasil pokok
Linggajati | Nov 1946 (ditandatangani Mar 1947) | Pengakuan de facto atas Jawa, Madura, Sumatra; rencana RIS
Renville | Januari 1948 | Garis van Mook; wilayah RI menyempit; TNI hijrah
Roem-Royen | Mei 1949 | Pemimpin RI kembali ke Yogyakarta; jalan ke KMB
KMB | 23 Agu–2 Nov 1949 | Pengakuan kedaulatan 27 Desember 1949; soal Irian Barat ditunda

RIS kembali menjadi NKRI pada 17 Agustus 1950 karena bentuk federal dianggap
warisan Belanda.

Gangguan keamanan

Peristiwa | Waktu | Tokoh/daerah
PKI Madiun | September 1948 | Musso, Amir Sjarifuddin
DI/TII | 1949–1960-an | Kartosuwiryo (Jabar), Daud Beureueh (Aceh), Kahar Muzakkar (Sulsel)
APRA | Januari 1950 | Westerling, Bandung
Andi Azis | April 1950 | Makassar
RMS | April 1950 | Soumokil, Maluku
PRRI/Permesta | 1957–1958 dan sesudahnya | Sumatra dan Sulawesi Utara; ketimpangan pusat-daerah

Demokrasi Liberal (1950–1959)
• Berdasar UUDS 1950 dengan sistem parlementer; tujuh kabinet, dari Natsir
sampai Djuanda.
• Pemilu pertama 1955: 29 September untuk DPR dan 15 Desember untuk
Konstituante. Empat besar: PNI, Masyumi, NU, PKI.
• Ekonomi: Gunting Syafruddin, Gerakan Benteng, nasionalisasi De Javasche Bank
menjadi Bank Indonesia, sistem Ali-Baba.
• Luar negeri: Konferensi Asia Afrika di Bandung, 18–24 April 1955.

Demokrasi Terpimpin (1959–1966)
Dekrit Presiden 5 Juli 1959: membubarkan Konstituante, kembali ke UUD 1945,
serta membentuk MPRS dan DPAS. Penyebab utamanya kegagalan Konstituante
menyusun UUD.
• Politik: Manipol-USDEK, Nasakom, kekuasaan terpusat; MPRS mengangkat
presiden seumur hidup (1963).
• Irian Barat: Trikora (19 Desember 1961), Perjanjian New York (1962), Pepera
(1969).
• Dwikora (1964): konfrontasi dengan Malaysia; Indonesia keluar dari PBB pada
Januari 1965.
• Ekonomi: inflasi sekitar 650% pada 1965–1966.
• Gerakan 30 September 1965 menewaskan enam jenderal dan seorang perwira;
diikuti kekerasan massal terhadap orang yang dituduh terkait PKI. Dalang
peristiwa ini masih diperdebatkan dalam berbagai versi sejarah.

6. Orde Baru sampai Reformasi

Lahirnya Orde Baru
Tritura berisi tuntutan membubarkan PKI, merombak kabinet, dan menurunkan
harga.

Kehidupan masa Orde Baru

Bidang | Kebijakan dan ciri
Politik | Pemilu enam kali (1971–1997), fusi partai 1973 menjadi PPP, PDI, dan Golkar; Dwifungsi ABRI; P4
Ekonomi | Repelita mulai 1969, Trilogi Pembangunan, Revolusi Hijau; swasembada beras 1984
Sosial | KB, transmigrasi, SD Inpres, Posyandu
Luar negeri | Kembali ke PBB 1966, pendirian ASEAN 1967

Trilogi Pembangunan: pemerataan, pertumbuhan ekonomi, stabilitas nasional.
Kelemahannya: KKN, sentralisasi, pembatasan pers dan kebebasan, serta
kesenjangan. Peristiwa kritis: Malari (1974), Petisi 50 (1980), Tanjung Priok (1984),
dan Kudatuli (27 Juli 1996).

Reformasi 1998
Tuntutan reformasi: adili Soeharto dan kroninya, amendemen UUD 1945, hapus
Dwifungsi ABRI, otonomi daerah, supremasi hukum, dan pemerintahan bersih dari
KKN.

Presiden | Masa | Catatan penting
B.J. Habibie | 1998–1999 | Pemilu 1999, kebebasan pers, referendum Timor Timur, UU otonomi
Abdurrahman Wahid | 1999–2001 | Pengakuan hak budaya Tionghoa, pemisahan TNI-Polri
Megawati Soekarnoputri | 2001–2004 | Pembentukan KPK dan MK, persiapan pilpres langsung
Susilo B. Yudhoyono | 2004–2014 | Presiden pertama hasil pemilihan langsung; perdamaian Aceh 2005
Joko Widodo | 2014–2024 | Pembangunan infrastruktur; pandemi Covid-19
Prabowo Subianto | 2024–kini | Dilantik 20 Oktober 2024

Membandingkan masa

Aspek | Terpimpin | Orde Baru | Reformasi
Kekuasaan | Terpusat pada Presiden | Terpusat, ditopang ABRI dan Golkar | Dibagi dan saling mengawasi
Pers | Dibatasi | Dibatasi lewat izin (SIUPP) | Lebih bebas (UU No. 40/1999)
Pemilu | Tidak diselenggarakan | Rutin, hasil didominasi Golkar | Multipartai, langsung sejak 2004
Daerah | Sentralistis | Sentralistis | Otonomi luas', 'TKA/Sejarah/TKA_Sejarah_Materi_Lengkap.pdf');

INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Sosiologi: Materi Lengkap' FROM mata_pelajaran WHERE nama_mapel = 'Sosiologi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Sosiologi: Materi Lengkap', '1. Sosiologi sebagai Ilmu
2. Hubungan dan Gejala Sosial
3. Penelitian Sosial
4. Kelompok Sosial, Kesetaraan, dan Konflik
5. Perubahan Sosial dan Globalisasi

1. Sosiologi sebagai Ilmu

Pengertian dan hakikat
Sosiologi berasal dari socius (kawan) dan logos (ilmu). Objek materialnya
masyarakat; objek formalnya hubungan antarmanusia dan proses yang timbul dari
hubungan itu.

Ciri sebagai ilmu | Arti
Empiris | Berdasar pengamatan terhadap kenyataan, bukan spekulasi
Teoretis | Menyusun abstraksi dari hasil pengamatan
Kumulatif | Teori baru memperbaiki dan memperluas teori lama
Nonetis | Menjelaskan fakta, bukan menilai baik atau buruk

Hakikatnya: ilmu sosial, kategoris (membahas apa yang terjadi, bukan yang
seharusnya), murni sekaligus dapat diterapkan, abstrak, mencari pola umum,
rasional-empiris, dan bersifat umum.

Sejarah lahirnya sosiologi
Sosiologi lahir di Eropa abad ke-19 sebagai jawaban atas perubahan besar:
Revolusi Prancis (politik), Revolusi Industri (ekonomi), urbanisasi, dan
berkembangnya ilmu pengetahuan.

Tokoh | Gagasan pokok
Auguste Comte | Pencetus istilah sosiologi (1838); hukum tiga tahap: teologis, metafisis, positif; statika dan dinamika sosial
Karl Marx | Sejarah adalah perjuangan kelas borjuis dan proletar; alienasi
Émile Durkheim | Fakta sosial; solidaritas mekanik dan organik; anomie; tipe bunuh diri sebagai gejala sosial
Max Weber | Tindakan sosial; verstehen; tipe otoritas; birokrasi; etika Protestan
Herbert Spencer | Masyarakat berevolusi seperti organisme
Georg Simmel | Bentuk-bentuk interaksi (sosiasi), konflik sebagai perekat
Pitirim Sorokin | Gejala sosial saling memengaruhi; mobilitas sosial
Tokoh | Gagasan pokok
Selo Soemardjan | Bapak sosiologi Indonesia; struktur sosial, proses sosial, dan perubahan sosial

Fakta sosial Durkheim memiliki tiga ciri: eksternal (di luar individu), koersif
(memaksa), dan umum (tersebar luas).

Tiga perspektif utama

Perspektif | Pandangan | Tokoh
Fungsionalisme struktural | Masyarakat adalah sistem yang bagian-bagiannya menjaga keseimbangan; ada fungsi manifes dan laten | Durkheim, Parsons (AGIL), Merton
Konflik | Masyarakat selalu berisi perebutan sumber daya dan kekuasaan | Marx, Dahrendorf, Coser
Interaksionisme simbolik | Makna dibentuk lewat simbol dalam interaksi sehari-hari | Mead, Blumer, Goffman

AGIL: Adaptation, Goal attainment, Integration, Latency
Contoh: Sekolah dilihat fungsionalis sebagai penyalur nilai dan keterampilan; oleh
teori konflik sebagai tempat ketimpangan diwariskan; oleh interaksionis sebagai
tempat label "pintar" atau "nakal" dibentuk.

Fungsi dan ruang lingkup
• Fungsi: perencanaan sosial, penelitian, pembangunan, dan pemecahan masalah
sosial.
• Peran sosiolog: peneliti, konsultan kebijakan, teknisi/perencana, dan pendidik.
• Cabang: sosiologi pendidikan, agama, hukum, keluarga, industri, politik,
perdesaan, perkotaan, kesehatan.
• Kajian mikro membahas interaksi tatap muka; kajian makro membahas struktur
dan lembaga besar.

2. Hubungan dan Gejala Sosial

Tindakan dan interaksi sosial

Tindakan sosial (Weber) | Contoh
Rasional instrumental | Belajar agar lulus seleksi: cara dan tujuan diperhitungkan
Rasional berorientasi nilai | Menolong korban karena keyakinan agama
Afektif | Memeluk teman karena haru
Tradisional | Mudik karena kebiasaan turun-temurun

Interaksi sosial adalah hubungan timbal balik yang saling memengaruhi. Syaratnya
kontak sosial (primer/sekunder, positif/negatif) dan komunikasi. Bentuknya
antarindividu, individu–kelompok, dan antarkelompok.
Faktor pendorong: imitasi (meniru), sugesti (menerima pandangan tanpa berpikir
kritis), identifikasi (ingin menjadi sama), simpati (tertarik dan ikut merasakan),
empati (menempatkan diri secara mendalam), dan motivasi.

Bentuk | Penjelasan
Kerja sama | Gotong royong, bargaining, kooptasi (menerima unsur baru dalam kepemimpinan), koalisi, joint venture
Asimilasi | Peleburan budaya hingga ciri lama memudar: A + B = C
Akulturasi | Unsur asing diterima tanpa menghilangkan budaya asli: A + B = AB
Amalgamasi | Peleburan lewat perkawinan antarkelompok
Kontravensi | Sikap antara persaingan dan konflik: ragu, menolak, menghasut, membocorkan rahasia

Menurut Goffman (dramaturgi), orang menampilkan diri berbeda di panggung
depan dan panggung belakang. Media sosial memperbesar panggung depan.

Nilai dan norma
Nilai adalah gagasan tentang yang baik dan diinginkan. Notonagoro membaginya
menjadi nilai material, vital, dan kerohanian (kebenaran, keindahan, moral,
religius). Norma adalah aturan beserta sanksinya.

Tingkat norma | Daya ikat | Contoh
Cara (usage) | Sangat lemah | Cara makan
Kebiasaan (folkways) | Celaan | Memberi salam
Tata kelakuan (mores) | Kuat, dianggap menyangkut moral | Larangan mencuri
Adat istiadat (custom) | Sangat kuat, sanksi adat | Upacara perkawinan adat
Hukum (laws) | Tertulis, dipaksakan negara | Aturan lalu lintas

Sosialisasi dan kepribadian
Itu tahap sosialisasi menurut George Herbert Mead. Cooley menyebut konsep diri
sebagai looking-glass self: kita membayangkan penampilan kita di mata orang
lain, membayangkan penilaiannya, lalu membentuk perasaan tentang diri.
• Sosialisasi primer terjadi di keluarga; sekunder terjadi sesudahnya di lingkungan
lebih luas.
• Resosialisasi memberi identitas baru, didahului desosialisasi; keduanya terlihat
di institusi total seperti lapas (Goffman).
• Pola represif menekankan hukuman dan kepatuhan; pola partisipatif
menekankan imbalan dan komunikasi dua arah.
• Agen: keluarga, teman sebaya, sekolah, media massa/digital, lingkungan kerja.
• Pembentuk kepribadian: warisan biologis, lingkungan fisik, kebudayaan,
pengalaman kelompok, pengalaman unik.

Lembaga sosial
Lembaga sosial adalah sistem norma untuk memenuhi kebutuhan pokok manusia.
Pelembagaan melalui empat tahap: dikenal, dipahami, ditaati, dihargai.

Lembaga | Fungsi manifes | Contoh fungsi laten
Keluarga | Reproduksi, sosialisasi, afeksi, ekonomi | Pewarisan status
Pendidikan | Menyampaikan ilmu dan keterampilan | Menunda masa dewasa, membentuk jaringan
Ekonomi | Produksi, distribusi, konsumsi | Kerusakan lingkungan
Agama | Pedoman hidup, solidaritas | Wisata religi
Politik | Ketertiban, pembagian kekuasaan | Terbentuknya elite

Penyimpangan dan pengendalian sosial

Teori penyimpangan | Inti
Labeling (Lemert, Becker) | Cap masyarakat mendorong penyimpangan primer menjadi sekunder
Asosiasi diferensial (Sutherland) | Penyimpangan dipelajari dari pergaulan
Anomie/ketegangan (Merton) | Kesenjangan antara tujuan budaya dan cara yang sah
Kontrol sosial (Hirschi) | Lemahnya ikatan dengan masyarakat
Konflik | Hukum mencerminkan kepentingan kelas berkuasa
Adaptasi Merton | Tujuan | Cara | Contoh
Konformitas | + | + | Belajar tekun agar berprestasi
Inovasi | + | − | Menyontek agar nilai tinggi
Ritualisme | − | + | Hadir di kelas tanpa niat belajar
Retretisme | − | − | Menarik diri dan menyalahgunakan obat
Pemberontakan | ± | ± | Mengganti tujuan dan cara dengan yang baru

Pengendalian sosial bersifat preventif (mencegah), represif (setelah terjadi), atau
gabungan. Caranya persuasif (ajakan) atau koersif (paksaan). Bentuknya gosip,
teguran, sanksi adat, ostrasisme (pengucilan), dan hukum pidana.

Gejala dan masalah sosial
Masalah sosial adalah kondisi yang dinilai sebagian besar warga bertentangan
dengan nilai dan perlu tindakan bersama. Sumbernya faktor ekonomi, budaya,
biologis, dan psikologis. Kemiskinan dibedakan menjadi:
• Absolut: pendapatan di bawah kebutuhan minimum; relatif: tertinggal
dibanding sekitarnya.
• Kultural: akibat kebiasaan atau sikap; struktural: akibat struktur yang
menutup akses.

Masyarakat multikultural
Masyarakat majemuk (Furnivall) terdiri atas kelompok yang hidup berdampingan
tanpa berbaur dalam satu kesatuan politik. Ciri menurut van den Berghe:
segmentasi, kurang konsensus, sering konflik, integrasi karena paksaan atau
ketergantungan ekonomi, dan dominasi kelompok tertentu. Multikulturalisme
melangkah lebih jauh: mengakui dan menghargai kesetaraan budaya.
• Sikap penghambat: etnosentrisme, primordialisme berlebihan, stereotip,
prasangka, diskriminasi.
• Sikap pendukung: toleransi, relativisme budaya, dialog, dan inklusi sosial.

3. Penelitian Sosial

Langkah penelitian
Topik yang baik: menarik, bermanfaat, terjangkau, dan datanya tersedia. Rumusan
masalah ditulis sebagai pertanyaan yang jelas dan dapat diuji.

Pendekatan

Aspek | Kuantitatif | Kualitatif
Tujuan | Menguji teori, mengukur | Memahami makna secara mendalam
Data | Angka | Kata, gambar, tindakan
Logika | Deduktif | Induktif
Instrumen | Kuesioner, tes | Peneliti sebagai instrumen utama
Sumber data | Responden/sampel acak | Informan, dipilih purposif atau snowball
Hasil | Dapat digeneralisasi | Terikat konteks

Jenis kualitatif: etnografi, studi kasus, fenomenologi, dan grounded theory. Jenis
kuantitatif: survei, eksperimen, dan korelasional. Metode campuran
menggabungkan keduanya.

Variabel dan hipotesis
• Variabel bebas memengaruhi; variabel terikat dipengaruhi; variabel kontrol
dijaga tetap.
• H0 menyatakan tidak ada hubungan; Ha menyatakan ada hubungan.
Contoh: "Pengaruh durasi media sosial terhadap waktu belajar siswa": durasi
media sosial adalah variabel bebas dan waktu belajar variabel terikat.

Populasi dan sampel

Teknik sampling | Cara
Acak sederhana | Setiap anggota berpeluang sama, misalnya undian
Sistematis | Mengambil tiap urutan ke-k
Berstrata | Populasi dibagi menurut lapisan, lalu diacak per lapisan
Klaster | Mengacak kelompok atau wilayah
Purposif | Dipilih karena memenuhi kriteria (nonacak)
Kuota | Memenuhi jumlah tertentu per kategori (nonacak)
Snowball | Informan menunjuk informan berikutnya (nonacak)

Rumus Slovin: n = N / (1 + N × e2)
Contoh: N = 400 dan e = 5% menghasilkan n = 400 / (1 + 400 × 0,0025) = 400 /
2 = 200 responden.

Data dan pengolahannya
Data primer diperoleh langsung (wawancara, observasi, angket). Data sekunder
berasal dari sumber yang sudah ada (laporan BPS, jurnal). Skala data: nominal,
ordinal, interval, rasio.
• Kuantitatif: editing, coding, tabulasi, lalu analisis statistik (mean, median,
modus, persentase).
• Kualitatif (Miles dan Huberman): reduksi data, penyajian data, penarikan
kesimpulan.
• Validitas berarti mengukur hal yang seharusnya diukur; reliabilitas berarti
hasilnya konsisten. Keabsahan data kualitatif diperiksa dengan triangulasi.
• Etika: persetujuan informan, kerahasiaan, kejujuran, dan tidak melakukan
plagiarisme.

4. Kelompok Sosial, Kesetaraan, dan Konflik

Kelompok sosial
Kelompok sosial memiliki kesadaran sebagai anggota, hubungan timbal balik,
faktor pengikat, struktur, dan pola perilaku. Kerumunan (crowd) bukan kelompok
sosial yang teratur karena bersifat sementara.

Dasar pembagian | Jenis pertama | Jenis kedua
Cooley: keeratan | Primer: akrab, tatap muka | Sekunder: formal, berdasar kepentingan
Tönnies: ikatan | Gemeinschaft (paguyuban): darah, tempat, pikiran | Gesellschaft (patembayan): kontrak, pamrih
Durkheim: solidaritas | Mekanik: kesamaan, hukum represif | Organik: pembagian kerja, hukum restitutif
Sumner: identifikasi | In-group: "kami" | Out-group: "mereka"
Merton: acuan | Membership group: anggota resmi | Reference group: dijadikan acuan
Struktur | Formal: aturan tertulis | Informal: tanpa aturan resmi

Dinamika kelompok adalah perubahan di dalam kelompok akibat pergantian
anggota atau pimpinan, konflik internal, perubahan tujuan, dan tekanan dari luar.

Diferensiasi dan stratifikasi
Dasar stratifikasi: kekayaan, kekuasaan, kehormatan, dan ilmu pengetahuan.
Weber membedakan kelas (ekonomi), status (prestise), dan partai (kekuasaan).
• Sistem tertutup: kasta; mobilitas vertikal hampir tidak mungkin.
• Sistem terbuka: kelas sosial; status dapat dicapai lewat usaha.
• Sistem campuran: terbuka pada satu bidang, tertutup di bidang lain.
• Status: ascribed (sejak lahir), achieved (diusahakan), assigned (diberikan atas
jasa).

Mobilitas sosial

Jenis | Contoh
Vertikal naik | Staf diangkat menjadi manajer
Vertikal turun | Pejabat diberhentikan
Horizontal | Guru pindah sekolah dengan jabatan sama
Antargenerasi | Anak petani menjadi dokter
Intragenerasi | Seseorang naik dari kasir menjadi pemilik toko

Saluran mobilitas (Sorokin): pendidikan, organisasi politik, ekonomi, keagamaan,
angkatan bersenjata, perkawinan. Dampak positifnya memacu prestasi; dampak
negatifnya kecemasan status dan konflik.

Ketidaksetaraan dan upaya kesetaraan
Ketidaksetaraan tampak dalam akses pendidikan, pekerjaan, kesehatan, teknologi,
gender, dan disabilitas. Bentuk diskriminasi gender: marginalisasi, subordinasi,
stereotip, kekerasan, dan beban ganda.
Kesetaraan (equality) memberi perlakuan sama; keadilan (equity)
menyesuaikan dukungan dengan kebutuhan. Upaya mencapainya: afirmasi,
bantuan sosial tepat sasaran, layanan inklusif, dan pemberdayaan komunitas.
Pemberdayaan komunitas berciri partisipatif, berbasis potensi lokal, mandiri, dan
berkelanjutan.

Struktur sosial dan potensi konflik
Konflik sosial
Konflik adalah pertentangan ketika satu pihak berusaha menyingkirkan atau
mengalahkan pihak lain. Penyebabnya perbedaan individu, kebudayaan,
kepentingan, dan perubahan sosial yang cepat.
• Menurut posisi: vertikal (atasan–bawahan), horizontal (sederajat), diagonal
(ketimpangan alokasi sumber daya).
• Coser: konflik realistis berasal dari tuntutan khusus; nonrealistis dari
kebutuhan melepas ketegangan.
• Dahrendorf: konflik bersumber dari pembagian otoritas.
• Dampak positif: solidaritas in-group menguat, norma diperbarui. Dampak
negatif: kerugian jiwa dan harta, disintegrasi.
• Kekerasan (Galtung): langsung, struktural, dan kultural.
Akomodasi | Cara penyelesaian
Negosiasi | Perundingan langsung antarpihak
Konsiliasi | Mempertemukan keinginan pihak bertikai lewat lembaga atau
konsiliator
Mediasi | Pihak ketiga netral, hanya memberi saran
Arbitrase | Pihak ketiga memberi keputusan yang mengikat
Ajudikasi | Melalui pengadilan
Toleransi | Tanpa persetujuan formal
Stalemate | Berhenti karena kekuatan seimbang
Koersi | Paksaan dari pihak yang lebih kuat

Integrasi sosial
Bentuk integrasi: normatif (norma bersama), fungsional (saling bergantung),
koersif (kekuasaan). Faktor pendorong: tujuan bersama, toleransi, keadilan
ekonomi, perkawinan campuran, dan ancaman dari luar.

5. Perubahan Sosial dan Globalisasi

Konsep dan teori
Perubahan sosial adalah perubahan pada struktur, lembaga, nilai, dan pola
perilaku masyarakat. Perubahan budaya lebih luas cakupannya. Ogburn menyebut
keterlambatan budaya nonmaterial menyesuaikan diri dengan budaya material
sebagai cultural lag.

Bentuk perubahan | Contoh
Evolusi (lambat) | Dari berburu ke pertanian menetap
Revolusi (cepat, mendasar) | Revolusi Industri
Kecil | Mode pakaian
Besar | Industrialisasi masyarakat agraris
Direncanakan | Program keluarga berencana
Tidak direncanakan | Dampak bencana atau urbanisasi
Regress / progress | Kemunduran / kemajuan bagi masyarakat

Penyebab, pendorong, dan penghambat
• Dari dalam: perubahan jumlah penduduk, penemuan baru, pertentangan,
pemberontakan.
• Dari luar: lingkungan alam, peperangan, pengaruh budaya lain.
• Pendorong: kontak budaya, pendidikan maju, sistem terbuka, orientasi masa
depan, penduduk heterogen.
• Penghambat: masyarakat terisolasi, vested interest, tradisi kuat, prasangka
terhadap hal baru, dan ideologi tertutup.

Modernisasi
Modernisasi menurut Koentjaraningrat berarti usaha hidup sesuai zaman dan
konstelasi dunia sekarang. Ciri manusia modern (Inkeles): terbuka pada
pengalaman baru, menghargai waktu, berencana, dan percaya ilmu pengetahuan.
Modernisasi berbeda dari westernisasi, yaitu meniru gaya Barat tanpa
menyaring.

Globalisasi
Globalisasi adalah menguatnya saling hubungan dunia lewat perdagangan,
teknologi, media, migrasi, dan organisasi internasional. Giddens menyebutnya
pemadatan ruang dan waktu.

Bidang | Dampak positif | Dampak negatif
Ekonomi | Pasar luas, investasi | Usaha lokal tersaing, ketimpangan
Budaya | Pertukaran budaya, promosi seni lokal | Homogenisasi, konsumerisme, hedonisme
Sosial | Informasi cepat, solidaritas global | Individualisme, kesenjangan digital
Politik | Demokrasi dan HAM menyebar | Campur tangan asing
Lingkungan | Kerja sama iklim | Eksploitasi sumber daya

Glokalisasi (Robertson) adalah penyesuaian unsur global dengan budaya lokal,
misalnya menu waralaba asing dengan sambal dan nasi.

Sikap kritis terhadap globalisasi
• Selektif dan literat digital: periksa sumber, bandingkan data, dan kenali hoaks.
• Perkuat kearifan lokal sebagai modal sosial, bukan sekadar hiasan.
• Bangun komunitas yang inklusif serta ekonomi lokal yang memanfaatkan pasar
global.
• Pertimbangkan keberlanjutan: manfaat hari ini tidak mengorbankan generasi
berikutnya.', 'TKA/Sosiologi/TKA_Sosiologi_Materi_Lengkap.pdf');

COMMIT;
