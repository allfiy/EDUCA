-- 22 materi kelas 12, diambil dari PDF di folder Materi-12.
SET NAMES utf8mb4;
START TRANSACTION;

INSERT IGNORE INTO mata_pelajaran (nama_mapel) VALUES
('Akuntansi'),
('Bahasa Inggris'),
('Bahasa Indonesia'),
('Biologi'),
('Fisika'),
('Geografi'),
('Kimia'),
('Matematika Peminatan'),
('Matematika Wajib'),
('Sejarah'),
('Sosiologi');

-- Akuntansi: Siklus Akuntansi Perusahaan Jasa
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Siklus Akuntansi Perusahaan Jasa' FROM mata_pelajaran WHERE nama_mapel = 'Akuntansi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Siklus Akuntansi Perusahaan Jasa', 'Submateri 1: Dasar Akuntansi dan Analisis Transaksi
Pengertian perusahaan jasa
Perusahaan jasa memperoleh pendapatan terutama dari pemberian layanan kepada pelanggan, misalnya salon,
bengkel, jasa konsultasi, dan usaha laundry.
Persamaan dasar akuntansi
Aset = Liabilitas + Ekuitas. Aset adalah sumber daya yang dimiliki atau dikuasai perusahaan; liabilitas adalah
kewajiban; ekuitas adalah hak pemilik atas aset setelah dikurangi kewajiban.
Akun utama
Aset meliputi kas, piutang, perlengkapan, dan peralatan. Liabilitas meliputi utang usaha. Ekuitas meliputi modal pemilik.
Akun nominal mencakup pendapatan dan beban.
Analisis transaksi
Setiap transaksi dianalisis berdasarkan akun yang terpengaruh serta apakah akun bertambah atau berkurang.
Pencatatan harus menjaga keseimbangan persamaan dasar akuntansi.
Contoh
Pemilik menyetor uang tunai Rp10.000.000 sebagai modal. Kas bertambah Rp10.000.000 dan modal bertambah
Rp10.000.000.

Submateri 2: Pencatatan Jurnal hingga Neraca Saldo
Bukti transaksi
Bukti transaksi dapat berupa kuitansi, faktur, nota, bukti kas masuk, bukti kas keluar, dan dokumen lain yang
menunjukkan terjadinya transaksi.
Jurnal umum
Jurnal umum mencatat transaksi secara kronologis dengan akun debit dan kredit. Contoh setoran modal: Debit Kas
Rp10.000.000; Kredit Modal Pemilik Rp10.000.000.
Aturan debit dan kredit
Aset bertambah di debit dan berkurang di kredit. Liabilitas dan ekuitas bertambah di kredit dan berkurang di debit.
Pendapatan bertambah di kredit, sedangkan beban bertambah di debit.
Buku besar
Buku besar mengelompokkan transaksi berdasarkan akun sehingga saldo masing-masing akun dapat diketahui.
Neraca saldo
Neraca saldo menyajikan saldo akun buku besar pada suatu tanggal. Jumlah debit harus sama dengan jumlah kredit,
tetapi keseimbangan ini belum menjamin tidak ada kesalahan pencatatan.
Catatan belajar: Pahami pengertian, ciri, faktor, contoh, dan hubungan antarkonsep. Untuk akuntansi, latih kembali aturan
debit-kredit dan bentuk jurnal dengan angka yang berbeda.
Materi ini merupakan ringkasan belajar umum kelas 12. Sesuaikan pendalaman dengan buku paket dan arahan guru di sekolah.

Materi Ringkas Kelas 12 SMA

Halaman 1', 'Akuntansi/Akuntansi_Materi_1_-_Siklus_Akuntansi_Perusahaan_Jasa.pdf');

-- Akuntansi: Penyesuaian dan Laporan Keuangan
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Penyesuaian dan Laporan Keuangan' FROM mata_pelajaran WHERE nama_mapel = 'Akuntansi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Penyesuaian dan Laporan Keuangan', 'Submateri 1: Jurnal Penyesuaian
Pengertian dan tujuan
Jurnal penyesuaian dibuat pada akhir periode agar saldo akun mencerminkan kondisi sebenarnya dan pendapatan
serta beban diakui pada periode yang tepat.
Perlengkapan terpakai
Perlengkapan yang telah digunakan dicatat sebagai beban. Jurnal: Debit Beban Perlengkapan; Kredit Perlengkapan.
Beban dibayar di muka
Bagian manfaat yang sudah digunakan menjadi beban. Jurnal: Debit Beban terkait; Kredit akun aset dibayar di muka.
Pendapatan diterima di muka
Jika jasa telah diberikan, bagian yang menjadi hak perusahaan diakui sebagai pendapatan. Jurnal: Debit Pendapatan
Diterima di Muka; Kredit Pendapatan.
Beban yang masih harus dibayar
Beban yang sudah terjadi tetapi belum dibayar dicatat sebagai beban dan utang. Jurnal: Debit Beban; Kredit Utang.
Penyusutan aset tetap
Penyusutan mengalokasikan biaya aset tetap selama masa manfaatnya. Jurnal: Debit Beban Penyusutan; Kredit
Akumulasi Penyusutan.

Submateri 2: Laporan Keuangan dan Penutupan
Laporan laba rugi
Menyajikan pendapatan dan beban selama periode tertentu. Laba bersih diperoleh dari total pendapatan dikurangi total
beban.
Laporan perubahan ekuitas
Menjelaskan perubahan modal pemilik selama periode. Untuk usaha perseorangan: Ekuitas akhir = Ekuitas awal +
Investasi tambahan + Laba bersih − Prive.
Laporan posisi keuangan
Menyajikan aset, liabilitas, dan ekuitas pada tanggal tertentu. Persamaan yang harus seimbang adalah Aset = Liabilitas
+ Ekuitas.
Laporan arus kas
Menyajikan penerimaan dan pengeluaran kas yang dikelompokkan ke aktivitas operasi, investasi, dan pendanaan.
Jurnal penutup
Jurnal penutup menutup akun nominal seperti pendapatan, beban, dan prive ke akun ikhtisar laba rugi atau modal
sesuai prosedur yang digunakan.
Urutan siklus
Neraca saldo → Jurnal penyesuaian → Neraca saldo disesuaikan → Laporan keuangan → Jurnal penutup → Neraca
saldo setelah penutupan.
Catatan belajar: Pahami pengertian, ciri, faktor, contoh, dan hubungan antarkonsep. Untuk akuntansi, latih kembali aturan
debit-kredit dan bentuk jurnal dengan angka yang berbeda.
Materi ini merupakan ringkasan belajar umum kelas 12. Sesuaikan pendalaman dengan buku paket dan arahan guru di sekolah.

Materi Ringkas Kelas 12 SMA

Halaman 1', 'Akuntansi/Akuntansi_Materi_2_-_Penyesuaian_dan_Laporan_Keuangan.pdf');

-- Bahasa Inggris: Job Application Letter
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Job Application Letter' FROM mata_pelajaran WHERE nama_mapel = 'Bahasa Inggris';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Job Application Letter', 'Surat lamaran kerja (job application letter) adalah surat formal untuk melamar
suatu posisi. Singkatan: S = subject, V1/V2/V3 = bentuk kata kerja, O = object.

1. Struktur surat
Sender''s address → Date → Recipient''s address → Salutation → Opening →
Body → Closing → Complimentary close → Signature

2. Simple present (kemampuan dan fakta)
(+) S + V1(s/es) + O
(−) S + do/does not + V1
(?) Do/Does + S + V1?
Contoh: I speak English and Indonesian. She works as an admin.

3. Present continuous (yang sedang dilakukan)
S + am/is/are + V-ing
Contoh: I am writing to apply for the position of cashier.

4. Simple past (pengalaman yang sudah selesai)
(+) S + V2
(−) S + did not + V1
(?) Did + S + V1?
Contoh: I graduated from high school in 2026.

5. Present perfect (pengalaman sampai sekarang)
(+) S + have/has + V3
(−) S + have/has not + V3
(?) Have/Has + S + V3?
Contoh: I have joined several computer courses.

6. Present perfect continuous
S + have/has been + V-ing + since/for
Contoh: I have been working part-time since June.

7. Kemampuan dan harapan
S + can / am able to + V1

I would like to + V1
I look forward to + V-ing
Contoh: I look forward to hearing from you.

8. Ungkapan tiap bagian
I am writing to apply for the position of + [posisi] + advertised on +
[sumber].
I have + [lama] + of experience in + [bidang].
Please find attached my + [dokumen].
Contoh: I would welcome the opportunity to discuss my application.

9. Salam pembuka dan penutup
Dear Mr./Ms. + [nama] → Yours sincerely
Dear Sir or Madam → Yours faithfully', 'Bahasa Inggris/27_Bahasa_Inggris_Job_Application_Letter.pdf');

-- Bahasa Inggris: News Item and Passive Voice
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'News Item and Passive Voice' FROM mata_pelajaran WHERE nama_mapel = 'Bahasa Inggris';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'News Item and Passive Voice', 'News item adalah teks yang memberitakan peristiwa layak berita. Passive voice
sering dipakai karena yang dipentingkan adalah peristiwa atau objeknya.

1. Struktur news item
Newsworthy event → Background events → Sources

2. Ciri kebahasaan
Judul singkat, action verbs, saying verbs (said, reported, stated), past tense, serta
keterangan waktu dan tempat.

3. Rumus dasar passive voice
Aktif: S + V + O
Pasif: O (jadi subjek) + be + V3 + (by + pelaku)

4. Simple present
S + am/is/are + V3
Contoh: They clean the room. → The room is cleaned.

5. Present continuous
S + am/is/are + being + V3
Contoh: They are building a school. → A school is being built.

6. Present perfect
S + have/has + been + V3
Contoh: Police have arranged a meeting. → A meeting has been arranged by
police.

7. Simple past
S + was/were + V3
Contoh: The team built a bridge. → A bridge was built by the team.

8. Past continuous
S + was/were + being + V3
Contoh: They were repairing the road. → The road was being repaired.

9. Past perfect
S + had + been + V3
Contoh: She had sent the report. → The report had been sent.

10. Simple future
S + will + be + V3
Contoh: The mayor will open the park. → The park will be opened by the mayor.

11. Modals
S + can/may/must/should + be + V3
Contoh: We must protect forests. → Forests must be protected.

12. Kalimat negatif dan tanya
(−) S + be + not + V3
(?) Be + S + V3?
Contoh: The road was not repaired. Was the road repaired?

13. Reported speech dalam berita
S + said (that) + klausa (tense biasanya mundur satu)
Contoh: "We are investigating," he said. → He said that they were investigating.', 'Bahasa Inggris/28_Bahasa_Inggris_News_Item_and_Passive_Voice.pdf');

-- Bahasa Indonesia: Ringkasan Bahasa Indonesia (Bagian 1)
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Ringkasan Bahasa Indonesia (Bagian 1)' FROM mata_pelajaran WHERE nama_mapel = 'Bahasa Indonesia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Ringkasan Bahasa Indonesia (Bagian 1)', 'Pelajaran 1: Paragraf
A. Pengertian
Paragraf adalah bagian tulisan berupa kumpulan kalimat padu yang memuat satu
ide pikiran. Fungsi utamanya menandai awal gagasan baru.
Syarat paragraf: memiliki kesatuan, kelengkapan, koherensi (kepaduan), dan
urutan pikiran yang runtut.

B. Kerangka paragraf
• Gagasan utama: pokok pikiran yang menjadi dasar pengembangan paragraf.

Biasanya berupa kalimat yang merangkum seluruh isi.
• Gagasan penjelas: gagasan yang menerangkan gagasan utama.

C. Jenis paragraf berdasarkan tujuan
• Deskripsi: menggambarkan orang, benda, atau tempat sehingga pembaca

seakan melihat, mendengar, atau merasakannya.
• Narasi: menceritakan kejadian sehingga pembaca seolah mengalaminya.
• Argumentasi: mengemukakan pendapat beserta alasan agar pembaca

percaya.
• Eksposisi: memberi informasi berupa teori, teknik, kiat, atau petunjuk untuk

menambah wawasan.
• Persuasi: mengajak atau membujuk pembaca agar mengikuti pendapat

penulis.

D. Jenis paragraf berdasarkan letak gagasan utama
• Deduktif: gagasan utama di awal, diikuti kalimat penjelas.
• Induktif: gagasan utama di akhir paragraf.
• Campuran: gagasan utama di awal dan ditegaskan lagi di akhir. Jika gagasan

tersebar di seluruh kalimat, sering disebut paragraf deskriptif atau menyebar.

E. Jenis paragraf induktif
• Analogi: membandingkan dua hal yang memiliki kesamaan sifat.
• Generalisasi: menarik kesimpulan umum dari beberapa fakta khusus.
• Kausal: menunjukkan hubungan sebab dan akibat.

Pelajaran 2: Berita, Fakta, dan Opini
A. Pengertian berita
Berita adalah laporan peristiwa berdasarkan fakta, disampaikan dengan bahasa
yang menarik dan aktual agar mudah dipahami.

B. Syarat berita
• Disusun berdasarkan fakta.
• Disiarkan dalam waktu yang dekat dengan kejadian (aktual).
• Menarik perhatian penyimak.
• Objektif: tanpa prasangka dan tanpa usaha memengaruhi.
• Sistematis.
• Lengkap, menjawab 5W+1H: apa, siapa, kapan, di mana, mengapa, dan

bagaimana.

C. Penyusunan naskah berita
• Judul mencerminkan isi, singkat, lengkap, mudah dipahami, menarik, dan tidak

bermakna ganda.
• Isinya logis, tata bahasanya benar, tidak ambigu, dan pilihan katanya tepat.

D. Fakta dan opini
Fakta adalah hal atau peristiwa yang benar-benar terjadi dan dapat dibuktikan.
Opini adalah gagasan, pendapat, atau harapan seseorang tentang suatu hal.
Kebenarannya masih perlu dibuktikan.

E. Ciri opini
• Belum pasti atau bersifat pengandaian.
• Berupa saran, usul, atau nasihat.
• Mengandung pandangan pribadi (subjektif).
• Sering memakai kata penyangatan, misalnya sangat atau paling.
• Sering berupa penafsiran hubungan sebab akibat.

F. Cara menentukan fakta dan opini
• Pahami inti persoalan atau topik.
• Catat bukti yang mendukung topik.
• Rinci pendapat redaktur tentang topik tersebut.

Pelajaran 3: Pidato
A. Pengertian
Pidato adalah kegiatan berbicara di depan umum untuk menyampaikan pendapat
tentang suatu hal.

B. Jenis pidato
• Informatif: memberi wawasan baru kepada pendengar.
• Persuasif: memengaruhi dan memotivasi pendengar agar melakukan sesuatu

yang bermanfaat.
• Rekreatif: menghibur pendengar.

C. Ciri pidato
• Materinya jelas, mudah dimengerti, dan objektif.
• Memberi wawasan baru yang menarik perhatian.
• Memiliki klimaks atau penutup berisi uraian penting.
• Tujuannya jelas.

D. Fungsi pidato
• Mempermudah komunikasi antara atasan dan bawahan.
• Mempermudah komunikasi antaranggota organisasi.

Pelajaran 4: Diskusi dan Karya Tulis
A. Pengertian diskusi
Diskusi adalah pembicaraan dua orang atau lebih untuk mencapai kesepakatan
atau keputusan bersama mengenai suatu masalah.
Unsur pelaksananya: pemimpin diskusi, notulis (pencatat hasil), dan peserta.

B. Etika berdiskusi
• Gunakan bahasa Indonesia yang baik dan benar.
• Sampaikan pendapat dan pertanyaan dengan singkat dan jelas.
• Sanggah pendapat dengan alasan logis, tanpa menghina atau menyinggung

perasaan.

C. Laporan hasil diskusi
Laporan harus sistematis, objektif, aktual, faktual, serta berbahasa singkat dan
jelas.
Susunan: judul yang mewakili isi, kata pengantar, daftar isi, bab perencanaan, bab
pelaksanaan, bab kesimpulan, dan lampiran (foto atau materi pendukung).

D. Pengertian karya tulis
Karya tulis ilmiah adalah karangan berisi ilmu pengetahuan yang sistematis, tidak
berprasangka, dan didasarkan pada penelitian serta teori.

E. Ciri karya tulis
• Merupakan hasil kajian penelitian atau kegiatan lapangan.
• Mengkaji masalah secara teoretis dengan prinsip dan teori.
• Datanya diperoleh dari berbagai sumber yang akurat.

F. Susunan karya tulis
• Pendahuluan: latar belakang, masalah yang dibahas, dan cara pemecahannya.
• Isi dan pembahasan: jawaban penulis atas masalah di pendahuluan.
• Kesimpulan: rangkuman jawaban dan hasil pembahasan, dapat disertai saran.

Pelajaran 5: Resensi dan Ringkasan
A. Pengertian resensi
Resensi adalah ulasan berisi penilaian terhadap buku, karya sastra, atau karya
seni, untuk menunjukkan keunggulan dan kelemahannya kepada pembaca.
Resensi ditulis singkat, menyeluruh, objektif, dan tepat sasaran.

B. Unsur resensi
• Jenis buku: fiksi atau nonfiksi.
• Latar belakang dan fisik buku: format, gambar, sampul, kertas, jenis huruf,

dan ketebalan.
• Bahasa: struktur kalimat, gaya bahasa, dan ungkapan.
• Nilai buku: gambaran umum isi; dapat dibandingkan dengan karya lain.
• Kesimpulan: layak atau tidaknya karya itu dibaca atau dinikmati.', 'Bahasa indonesia/Bahasa_Indonesia_Bagian_1.pdf');

-- Bahasa Indonesia: Ringkasan Bahasa Indonesia (Bagian 2)
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Ringkasan Bahasa Indonesia (Bagian 2)' FROM mata_pelajaran WHERE nama_mapel = 'Bahasa Indonesia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Ringkasan Bahasa Indonesia (Bagian 2)', 'Pelajaran 6: Tabel dan Grafik
A. Pengertian
• Grafik: gambar yang menunjukkan naik turunnya suatu hasil atau data

statistik.
• Tabel: daftar informasi berupa nama atau bilangan yang disusun dalam baris

dan kolom.
Keduanya menyajikan data secara ringkas agar mudah dipahami.

B. Hal yang perlu diperhatikan
• Judul: menggambarkan data yang disajikan.
• Satuan: misalnya jiwa, buah, ekor, ribuan, atau jutaan.
• Isi kolom: rincian data yang menjadi dasar kesimpulan.
• Sumber: untuk menilai keakuratan data.

Pelajaran 7: Puisi
A. Pengertian
Puisi adalah karya sastra berbahasa konotatif yang kaya makna, perbandingan,
kiasan, dan lambang, sehingga indah dan merdu.

B. Unsur bentuk
• Rima: pengulangan bunyi di awal, tengah, atau akhir baris.
• Irama: alunan tinggi-rendah dan kuat-lemah yang menimbulkan kemerduan

dan suasana.

C. Diksi dan bahasa kias
Diksi adalah pilihan kata atau frasa. Bahasa kias dipakai untuk mencapai efek
tertentu.
• Personifikasi: benda diperlakukan seperti manusia.
• Metafora: perbandingan langsung tanpa kata pembanding.
• Perumpamaan: perbandingan dengan kata pembanding, misalnya seperti atau

bagai.

D. Citraan dan makna
Citraan adalah gambaran penglihatan, pendengaran, rabaan, pengecapan,
penciuman, dan gerak.
Makna ditangkap melalui kepekaan batin dan daya kritis pembaca.

E. Jenis puisi
• Puisi lama: puisi rakyat anonim yang terikat aturan, seperti pantun, syair, dan

gurindam.
• Puisi baru: berkembang sekitar 1930-an, seperti distikon, terzina, kuatren,

kuin, sekstet, septima, oktaf, dan soneta.
• Puisi bebas: tidak terikat kaidah penulisan puisi lama.

F. Mengubah puisi menjadi prosa
• Parafrasekan puisi dengan memberi penanda makna pada kata-kata penyair.
• Hubungkan kata lugas, kiasan, dan lambang, tidak hanya dengan logika.
• Perhatikan kata abstrak, gambaran yang hidup, dan nilai yang dikandung.

Pelajaran 8: Novel dan Cerpen
A. Pengertian
• Novel: karya prosa yang biasanya menceritakan kehidupan seseorang secara

panjang.
• Cerpen: cerita prosa pendek yang berfokus pada satu aspek kehidupan.

B. Unsur intrinsik
• Tema: ide pokok cerita, misalnya cinta kasih, dendam, kerohanian, keadilan,

kesetiaan, atau persahabatan.
• Alur: urutan kejadian dalam cerita.
• Latar: waktu, tempat, dan lingkungan terjadinya cerita.
• Penokohan: gambaran watak tokoh.
• Sudut pandang: posisi pengarang dalam bercerita.
• Amanat: pesan atau nasihat pengarang.

C. Unsur ekstrinsik
Unsur dari luar cerita yang memengaruhinya, seperti sikap, keyakinan, dan
pandangan hidup pengarang.

Pelajaran 9: Surat
A. Pengertian
Surat adalah komunikasi tertulis antara seseorang atau lembaga dengan pihak
lain.

B. Bagian surat
• Kepala surat.
• Pembukaan: tanggal, nomor, lampiran, perihal, dan alamat tujuan.
• Isi surat.
• Penutup: salam penutup, tanda tangan, nama terang, jabatan, dan tembusan

jika ada.

C. Jenis surat
• Resmi: untuk situasi resmi, misalnya surat dinas dan surat niaga.
• Tidak resmi: untuk keperluan pribadi, misalnya surat anak kepada orang tua.

Pelajaran 10: Drama
A. Pengertian
Drama adalah cerita yang ditampilkan lewat dialog disertai gerak atau aksi dalam
pementasan.

B. Unsur drama
• Tema: pokok pikiran yang mendasari cerita.
• Tokoh: pelaku yang mengungkapkan cerita lewat dialog.
• Latar: tempat atau lingkungan peristiwa.
• Alur (plot): perkembangan peristiwa yang didorong motivasi tokoh.

C. Unsur intrinsik dan ekstrinsik
Intrinsik meliputi tema, amanat, karakter tokoh, alur, dan latar. Drama umumnya
tidak memakai sudut pandang karena disampaikan langsung oleh tokoh. Ekstrinsik
berasal dari luar naskah, misalnya latar belakang pengarang dan kondisi
masyarakat.
Ciri khas pementasan: akting, kostum, dan dekorasi panggung.', 'Bahasa indonesia/Bahasa_Indonesia_Bagian_2.pdf');

-- Biologi: Reproduksi Sel
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Reproduksi Sel' FROM mata_pelajaran WHERE nama_mapel = 'Biologi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Reproduksi Sel', 'Siklus sel
Interfase terdiri atas G1 (tumbuh dan sintesis enzim), S (duplikasi DNA), dan G2
(duplikasi organel dan persiapan membelah). Lalu fase M (mitosis) dan sitokinesis.

Mitosis
Urutan: profase, metafase, anafase, telofase ("Pro-M-A-T").
Profase: kromosom (sudah berduplikasi saat fase S) memadat, nukleolus dan
membran inti menghilang, sentriol menuju kutub.
Metafase: kromosom berjajar di bidang pembelahan.
Anafase: kromatid saudara berpisah menuju kutub.
Telofase: kebalikan profase, membran inti terbentuk kembali.
Sitokinesis: sitoplasma terbagi dua.
Hasil: 2 sel diploid (2n) identik dengan induk, satu kali pembelahan, untuk
pertumbuhan dan regenerasi.

interfase

profase

metafase

anafase

telofase

sitokinesis

Meiosis I
Profase I: leptoten (kromatin menjadi kromosom), zigoten (homolog berpasangan),
pakiten (tetrad, terjadi pindah silang), diploten (kiasma terlihat), diakinesis (akhir
profase).
Metafase I: pasangan homolog berjajar di bidang pembelahan. Anafase I: homolog
berpisah, kromatid masih berlengan ganda. Telofase I dan sitokinesis: 2 sel
haploid.

sel induk 2n

meiosis I

meiosis II
4 sel n

Meiosis II
Tidak didahului duplikasi DNA. Profase II, metafase II (kromosom berjajar), anafase
II (kromatid saudara berpisah), telofase II, dan sitokinesis.
Hasil: 4 sel haploid (n) berlengan tunggal, sifatnya berbeda dengan induk, untuk
mengurangi jumlah kromosom pada sel kelamin.

Spermatogenesis
Spermatogonium (2n) bermitosis, lalu menjadi spermatosit primer (2n). Meiosis I
menghasilkan 2 spermatosit sekunder (n). Meiosis II menghasilkan 4 spermatid (n),
yang berdiferensiasi menjadi spermatozoa.
2n

spermatogonium

spermatosit primer

spermatosit sekunder

spermatid → spermatozoa', 'Biologi/Reproduksi_Sel.pdf');

-- Fisika: Induksi Elektromagnetik
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Induksi Elektromagnetik' FROM mata_pelajaran WHERE nama_mapel = 'Fisika';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Induksi Elektromagnetik', 'Fluks magnetik
Banyaknya garis medan magnet yang menembus suatu luasan.
Φ = B A cos θ
θ = sudut antara B dan garis normal bidang; Φ dalam weber, B dalam T, A dalam
m².
N

mendekat: ditolak

menjauh: ditarik

Hukum Faraday
Perubahan fluks pada kumparan tertutup menimbulkan GGL induksi.
ε = −N ΔΦ/Δt
sesaat: ε = −N dΦ/dt
I = ε/R
Luas berubah: ε = −N B cos θ ΔA/Δt
Medan berubah: ε = −N A cos θ ΔB/Δt
Sudut berubah: ε = −N B A (cos θ2 − cos θ1)/Δt
GGL dapat timbul dengan menggerakkan magnet keluar masuk kumparan,
memutar magnet di depan kumparan, memutus-sambung arus kumparan primer,
atau mengalirkan arus AC pada kumparan primer di dekat kumparan sekunder.

Hukum Lenz
Arus induksi menimbulkan medan yang melawan perubahan fluks penyebabnya.
Kutub yang mendekat ditolak, kutub yang menjauh ditarik. Magnet diam tidak
menimbulkan arus.

Kawat bergerak dalam medan
ε=Blv
I = Blv/R
gaya pada kawat: F = B² l² v / R

Arah gaya Lorentz berlawanan dengan arah gerak kawat.

kawat bergerak dalam medan B

Induktansi diri
ε = −L dI/dt
L = NΦ/I
Solenoida: L = μ0 N² A / l
dengan inti: L = μ0 μr N² A / l
Saat sakelar pada rangkaian kumparan dan lampu dibuka, lampu masih menyala
sesaat karena perubahan fluks.

Induktansi timbal balik dan energi
M = μ0 N1 N2 A / l = N2 Φ / I1
Energi: W = ½ L I²
rapat energi: u = B²/(2μ0)

Transformator
Alat pengubah tegangan bolak-balik. Step up: Np < Ns, Vp < Vs, Ip > Is. Step down
kebalikannya.
Ideal: Vp/Vs = Np/Ns = Is/Ip
Pp = Ps
Tidak ideal: η = (Ps/Pp) × 100% = (Vs Is)/(Vp Ip) × 100%
daya hilang = Pp − Ps
Alat pada tegangan berbeda: P1/P2 = (V1/V2)²

Np, Vp

Ns, Vs

transformator

generator

Generator
Mengubah energi gerak menjadi listrik. Stator adalah bagian diam, rotor bagian
berputar. Generator AC memakai cincin selip, generator DC memakai komutator
(cincin belah); keduanya dengan sikat.
ε maks = N B A ω
ε = ε maks sin ωt
ω = 2πf = 2π/T', 'Fisika/Induksi_Elektromagnetik.pdf');

-- Fisika: Induksi dan Gaya Magnet
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Induksi dan Gaya Magnet' FROM mata_pelajaran WHERE nama_mapel = 'Fisika';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Induksi dan Gaya Magnet', 'Medan magnet
Daerah yang masih dipengaruhi gaya magnet. Garis medan keluar dari kutub utara
menuju selatan. Tanda titik berarti keluar bidang (menuju pembaca), silang berarti
masuk bidang.
I

kawat lurus

kawat melingkar

solenoida (l, N)

Kawat lurus berarus
B = μ0 I / (2πa)
μ0 = 4π × 10⁻⁷ Wb/Am
I = arus (A), a = jarak titik ke kawat (m), B dalam tesla. B adalah vektor: searah
dijumlahkan, berlawanan dikurangkan.
Dua medan bersudut θ: BR = √(B1² + B2² + 2 B1 B2 cos θ)

Titik bermedan nol di antara dua kawat sejajar
I1/a1 = I2/a2
Arus searah: titik nol berada di antara kedua kawat. Arus berlawanan: di luar,
dekat arus yang lebih kecil.

Kawat melingkar
Di pusat: B = μ0 I / (2a)
di sumbu: B = (μ0 I / 2a) sin³α
Untuk N lilitan, hasil dikalikan N.

Solenoida dan toroida
Solenoida, tengah: B = μ0 I N / l
ujung: setengah nilai tengah
Toroida: B = μ0 I N / (2πr)
r = (a1 + a2)/2

toroida

Gaya Lorentz pada kawat
F = B I l sin θ
Kaidah tangan kanan: ibu jari arah I, empat jari arah B, telapak arah gaya.
I1

B masuk bidang

searah: tarik-menarik

lintasan lingkaran

Dua kawat sejajar
F/l = μ0 I1 I2 / (2πa)
Arus searah tarik-menarik, arus berlawanan tolak-menolak.

Muatan bergerak
F = q v B sin θ
Muatan positif memakai tangan kanan, muatan negatif arahnya berlawanan
(tangan kiri). Muatan proton +1,6 × 10⁻¹⁹ C, elektron −1,6 × 10⁻¹⁹ C.

Lintasan muatan
v sejajar B (0° atau 180°): gaya nol, gerak lurus. v tegak lurus B: lintasan
lingkaran. Sudut lain: lintasan spiral (heliks).
R = mv/(qB)
T = 2πm/(qB)
Heliks: R = m v sin θ / (qB)', 'Fisika/Induksi_Magnet.pdf');

-- Geografi: Interaksi Kota dan Pusat Pertumbuhan
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Interaksi Kota dan Pusat Pertumbuhan' FROM mata_pelajaran WHERE nama_mapel = 'Geografi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Interaksi Kota dan Pusat Pertumbuhan', 'Penyebab interaksi antarwilayah
Komplementaritas (saling melengkapi karena sumber daya berbeda); kesempatan
antara (ada wilayah atau sumber daya pengganti); kemudahan transfer
(dipengaruhi jarak, biaya, dan kelancaran angkutan).

Zona interaksi kota menurut Bintarto
City (pusat kota); suburban (tempat tinggal penglaju); suburban fringe (tepi
suburban); urban fringe (tepi kota paling luar); rural urban fringe (jalur batas
desa-kota); rural (perdesaan).

1. city
2. suburban
3. suburban fringe
4. urban fringe
5. rural urban fringe
6. rural

Model gravitasi
I = (P1 × P2) / J²
I = kekuatan interaksi, P = jumlah penduduk, J = jarak.

Teori titik henti
Memperkirakan batas wilayah perdagangan dua kota dan lokasi fasilitas di
antaranya.
TH = J / (1 + √(Pa/Pb))
TH dihitung dari kota b (penduduk lebih kecil), J = jarak a-b.

Teori grafik
Indeks konektivitas β = jumlah jaringan jalan / jumlah kota

Teori tempat sentral (Christaller)
Range adalah jarak yang bersedia ditempuh untuk memperoleh barang; threshold
adalah jumlah penduduk minimal agar penyediaan barang bertahan. Asumsi:
topografi seragam dan tingkat ekonomi penduduk relatif homogen.
K = 3 asas pasar
K = 4 asas lalu lintas
K = 7 asas administrasi

K = 3 pasar

K = 4 lalu lintas

K = 7 administrasi

Kutub pertumbuhan (Perroux)
Pembangunan tidak muncul serentak, melainkan dari pusat tertentu yang
memancarkan kekuatan sentrifugal (ke luar) dan sentripetal (menarik ke dalam).

Wilayah pembangunan Indonesia (pembagian masa lalu)
WPU A, Medan: WP I (Aceh, Sumatra Utara), WP II (Sumatra Barat, Riau).
WPU B, Jakarta: WP III (Sumatra Selatan, Bengkulu, Jambi), WP IV (Lampung,
Jakarta, Jawa Barat, Jawa Tengah, Yogyakarta), WP V (Kalimantan Barat).
WPU C, Surabaya: WP VI (Jawa Timur, Bali), WP VII (Kalimantan Selatan, Tengah,
Timur).
WPU D, Makassar: WP VIII (NTB, NTT, Sulawesi Selatan, Tenggara), WP IX (Sulawesi
Tengah, Utara), WP X (Maluku, Irian Jaya).', 'Geografi/Interaksi_Kota_dan_Pusat_Pertumbuhan.pdf');

-- Geografi: Lokasi Industri dan Persebarannya
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Lokasi Industri dan Persebarannya' FROM mata_pelajaran WHERE nama_mapel = 'Geografi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Lokasi Industri dan Persebarannya', 'Faktor penentu
Bahan baku, modal, tenaga kerja, sumber tenaga, transportasi, pemasaran,
pemerintahan yang stabil, kondisi ekonomi, dan teknologi.

Teori lokasi
Weber: lokasi dengan biaya paling rendah, mempertimbangkan bahan mentah,
konsumen, dan tenaga kerja.
Indeks Material = bobot bahan baku lokal / bobot produk akhir
IM > 1 mendekati bahan baku; IM < 1 mendekati pasar.
Losch: lokasi optimal menguasai pasar terluas. Hotelling: strategi lokasi dua
perusahaan yang bersaing. Pred: pilihan lokasi dipengaruhi tingkat pengetahuan
pengusaha.
pasar

bahan baku 1

pasar

bahan baku 2
bahan baku 1
IM > 1: dekat bahan baku

bahan baku 2
IM < 1: dekat pasar

Klasifikasi menurut bahan baku
Ekstraktif (langsung dari alam: pertambangan, perikanan, kehutanan),
nonekstraktif (bahan dari industri lain, misalnya garmen), fasilitatif (jasa).

Klasifikasi Deperindag
Kimia dasar (kertas, pupuk, semen), mesin dan logam dasar (besi baja,
kendaraan), aneka industri (makanan, tekstil, pakaian), industri kecil (tahu, tempe,
roti).

Menurut tenaga kerja
Besar ≥ 100
sedang 20–99
kecil 5–19
rumah tangga 1–4 orang

Menurut tahapan
Hulu: bahan mentah menjadi setengah jadi. Hilir: setengah jadi menjadi barang
jadi.

Menurut orientasi lokasi
Bahan baku: bahan mudah rusak atau mahal diangkut. Tenaga kerja: padat karya
seperti tekstil. Pasar: produk mudah rusak atau mahal diangkut, seperti makanan,
minuman, dan kaca.

Wilayah Pusat Pertumbuhan Industri (8 WPPI)
Sumatra bagian utara (Medan sampai Padang); Sumatra bagian selatan
(Palembang, Baturaja, Lampung, Cilegon); Jawa dan Bali; Kalimantan bagian timur;
Sulawesi (Makassar, Palu, Minahasa); Batam dan Pontianak; Indonesia Timur
bagian selatan (Kupang); Indonesia Timur bagian utara (Biak, Merauke,
Halmahera).

Kawasan industri dan kawasan berikat
Kawasan industri: areal pemusatan industri dengan sarana lengkap yang dikelola
perusahaan kawasan, untuk mempercepat, memudahkan, dan menata industri
berwawasan lingkungan.
Kawasan berikat: kawasan pabean khusus; bea dan pungutan belum dikenakan
sampai barang dikeluarkan untuk impor, ekspor, atau reekspor.

Relokasi industri
Bagi negara maju: mengurangi pencemaran, mendekati bahan baku dan pasar,
upah murah. Bagi negara berkembang: alih teknologi, menyerap tenaga kerja,
menumbuhkan usaha lain.', 'Geografi/Lokasi_Industri.pdf');

-- Kimia: Elektrolisis
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Elektrolisis' FROM mata_pelajaran WHERE nama_mapel = 'Kimia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Elektrolisis', 'Sel elektrolisis
Mengubah energi listrik menjadi energi kimia. Katode bermuatan negatif (reduksi),
anode positif (oksidasi); ingat "KNAP".
Komponennya elektrolit (larutan yang mengandung air, atau leburan tanpa air)
dan elektrode (inert: Pt, C, Au; tidak inert: selain itu).

anode (+)

katode (−)

oksidasi

reduksi
kation
anion
elektrolit

Reduksi di katode, larutan
Kation golongan IA, IIA, Al³⁺, dan Mn²⁺: air yang direduksi.
2H2O + 2e⁻ → H2 + 2OH⁻
Kation lain: Mⁿ⁺ + ne⁻ → M
ion asam: 2H⁺ + 2e⁻ → H2

Reduksi di katode, leburan
Kation apa pun direduksi sendiri.
Lⁿ⁺ + ne⁻ → L

Oksidasi di anode inert
Sisa asam oksi (SO4²⁻, NO3⁻ dan sejenisnya): air yang dioksidasi.
2H2O → 4H⁺ + O2 + 4e⁻
Halida: 2X⁻ → X2 + 2e⁻
Basa: 4OH⁻ → 2H2O + O2 + 4e⁻
oksida (leburan): 2O²⁻ → O2 + 4e⁻

Anode tidak inert
Logam anode itu sendiri teroksidasi.

M → Mⁿ⁺ + ne⁻

Contoh reaksi
Contoh: Larutan MgCl2, elektrode Pt: 2H2O + 2Cl⁻ → H2 + 2OH⁻ + Cl2.
Contoh: Leburan Al2O3, elektrode inert: 2Al2O3 → 4Al + 3O2.

Hukum Faraday I
1 F = 1 mol elektron = 96.500 C
jumlah F = Q/96.500 = I t/96.500
w = e F = (Ar/valensi) × I t / 96.500
w = massa endapan (g), I = arus (A), t = waktu (s), e = massa ekuivalen.

Hukum Faraday II
Pada sel yang disusun seri, muatannya sama.
w1/e1 = w2/e2
mol1 × val1 = mol2 × val2', 'Kimia/Elektrolisis.pdf');

-- Kimia: Kimia Inti
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Kimia Inti' FROM mata_pelajaran WHERE nama_mapel = 'Kimia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Kimia Inti', 'Lambang partikel
Alfa = inti helium (massa 4, muatan +2). Beta = elektron (0, −1). Gamma (0, 0).
Positron (0, +1). Proton (1, +1). Neutron (1, 0). Deuteron (2, +1). Triton (3, +1).

Reaksi peluruhan
Inti memancarkan partikel. Nomor massa dan muatan kedua ruas harus sama.
U-238 (92) → Th-234 (90) + α
Ra-226 (88) → Rn-222 (86) + α
C-14 (6) → N-14 (7) + β

Reaksi penembakan (transmutasi)
N-14 + α → O-17 + p, ditulis N-14 (α, p) O-17
Al-27 + n → Si-28 + β, ditulis Al-27 (n, β) Si-28

Reaksi fisi
U-235 + n → Sr-94 + Xe-139 + 3n

Isotop, isoton, isobar
Isotop: proton sama (C-12 dan C-14). Isoton: neutron sama (C-14 dan N-15).
Isobar: nomor massa sama (C-14 dan N-14).

Waktu paruh
Waktu yang diperlukan agar zat meluruh menjadi setengahnya.
Nt = N0 × (½)^(t / t½)
N0 = jumlah awal, Nt = sisa, t = lama penyimpanan.
Contoh: Berkurang 87,5% dalam 30 jam: sisa 1/8 = (½)³, sehingga t½ = 10 jam.

N0/2
N0/4
N0/8
t
0', 'Kimia/Kimia_Inti.pdf');

-- Kimia: Kimia Unsur
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Kimia Unsur' FROM mata_pelajaran WHERE nama_mapel = 'Kimia';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Kimia Unsur', 'Sifat keperiodikan
Ke bawah dalam golongan bertambah: jari-jari, sifat reduktor, basa, dan logam. Ke
kanan dan ke atas cenderung bertambah: keasaman, afinitas elektron, energi
ionisasi, keelektronegatifan, sifat oksidator.

Konfigurasi elektron
1s 2s 2p 3s 3p 4s 3d 4p 5s 4d 5p 6s 4f 5d 6p 7s 5f 6d 7p
Kapasitas s = 2, p = 6, d = 10, f = 14.
Contoh: As (33): [Ar] 4s² 3d¹⁰ 4p³, periode 4 golongan VA. Cr (24): [Ar] 4s¹ 3d⁵,
periode 4 golongan VIB.

Gas mulia (VIIIA)
He, Ne, Ar, Kr, Xe, Rn. Elektron valensi 8 (He 2), stabil, monoatomik, energi ionisasi
besar. Ke bawah titik didih naik dan makin mudah dibuat senyawa (misalnya Xe).
Rn radioaktif. He terbanyak di alam semesta, Ar terbanyak di atmosfer.
Manfaat: He balon dan campuran tabung selam, Ne dan Kr lampu, Ar pengelasan,
Xe anestesi, Rn terapi kanker.

Halogen (VIIA)
F, Cl, Br, I, At (radioaktif). Elektron valensi 7, oksidator kuat, sangat reaktif, unsur
bebasnya diatomik. F2 gas kuning muda, Cl2 gas hijau kekuningan, Br2 cairan
cokelat, I2 padatan hitam yang mudah menyublim.
Dengan logam membentuk senyawa ion (NaCl), dengan nonlogam senyawa
kovalen (CCl4).
Halogen di atas dapat mengoksidasi ion halida di bawahnya.
Contoh: Cl2 + 2KBr → 2KCl + Br2, sedangkan Br2 tidak bereaksi dengan F⁻.
Kekuatan asam: HF < HCl < HBr < HI
Titik didih: HF > HI > HBr > HCl
HF tinggi karena ikatan hidrogen (H dengan F, O, atau N); yang lain mengikuti Mr.

Alkali (IA)
Li, Na, K, Rb, Cs, Fr. Logam lunak, titik leleh rendah, reduktor kuat, sangat reaktif
terhadap air. Dibuat dengan elektrolisis leburan garam klorida.
2Na + 2H2O → 2NaOH + H2
Warna nyala: Li merah, Na kuning, K ungu, Rb merah keunguan, Cs biru.

Manfaat: Li baterai; NaCl garam dapur; Na2CO3 pelunak air; NaHCO3 soda kue;
NaOH soda api; Na2SO4 pencahar; KCl pupuk; KClO3 korek api dan petasan.

Alkali tanah (IIA)
Be, Mg, Ca, Sr, Ba, Ra (radioaktif). Reaktif tetapi di bawah golongan IA; energi
ionisasi dan titik leleh lebih tinggi. Dibuat dari elektrolisis leburan klorida (proses
Dow untuk Mg).
Mg + 2H2O (panas) → Mg(OH)2 + H2
Warna nyala: Mg putih terang, Ca jingga, Sr merah, Ba hijau.
Manfaat: Be dan Mg paduan pesawat; Mg(OH)2 antasida; MgSO4 garam inggris;
CaSO4 gips; CaCO3 bahan semen; Sr dan Ba kembang api.

Air sadah
Mengandung Ca²⁺ atau Mg²⁺. Sadah sementara mengandung HCO3⁻, sadah tetap
mengandung SO4²⁻ atau Cl⁻.

Periode 3
Na, Mg, Al (logam); Si (metaloid); P, S, Cl, Ar (nonlogam). Na dan Mg basa, Al
amfoter, Si sampai Cl asam. Na sampai Al reduktor, P sampai Cl cenderung
oksidator, Ar inert. Cl dan Ar berwujud gas.
Energi ionisasi: Na < Al < Mg < Si < S < P < Cl < Ar
Mg (subkulit penuh) dan P (setengah penuh) lebih stabil. Kemiripan diagonal:
Li-Mg, Be-Al, B-Si.
kJ/mol

1521
1251
1000

1012

Logam transisi periode 4
Sc sampai Zn. Semuanya logam padat, dapat membentuk ion kompleks. Elektron
tak berpasangan membuat senyawanya berwarna, biloks beragam, paramagnetik,
katalis, dan titik leleh tinggi. Zn (subkulit d penuh) umumnya tidak menunjukkan
sifat tersebut. Hg berwujud cair.

Ion kompleks
Atom pusat (kation logam) + ligan (anion atau molekul), terikat secara kovalen
koordinasi. Bilangan koordinasi = jumlah ikatan ligan, umumnya 2, 4, atau 6.
Ligan netral: H2O akua, NH3 amina, NO nitrosil, CO karbonil.
Ligan negatif: F⁻ fluoro, Cl⁻ kloro, Br⁻ bromo, I⁻ iodo, OH⁻ hidrokso, NO2⁻ nitro,
CN⁻ siano, SCN⁻ tiosianato, C2O4²⁻ oksalato, CO3²⁻ karbonato, SO4²⁻ sulfato,
S2O3²⁻ tiosulfato.
Nama: jumlah ligan + nama ligan (urut abjad) + nama atom pusat +
(biloks)
Awalan: di, tri, tetra, penta, heksa. Pada ion negatif atom pusat diberi akhiran -at:
kromat, manganat, ferat, kuprat, argentat, zinkat, aurat, nikelat, platinat.
Contoh: [Cu(NH3)4](NO3)2 = tetraaminatembaga(II) nitrat. K4[Fe(CN)6] = kalium
heksasianoferat(II). Fe4[Fe(CN)6]3 = besi(III) heksasianoferat(II).', 'Kimia/Kimia_Unsur.pdf');

-- Matematika Peminatan: Fungsi, Komposisi, dan Invers
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Fungsi, Komposisi, dan Invers' FROM mata_pelajaran WHERE nama_mapel = 'Matematika Peminatan';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Fungsi, Komposisi, dan Invers', 'Fungsi dari A ke B adalah relasi yang memasangkan setiap anggota A dengan
tepat satu anggota B. A disebut domain, B kodomain, dan himpunan hasilnya
range.

1. Jenis fungsi berdasarkan pasangan
Injektif (satu-satu): input berbeda menghasilkan output berbeda. Surjektif (pada):
semua anggota kodomain terpakai. Bijektif: injektif sekaligus surjektif.

2. Bentuk fungsi yang sering dipakai
Linear: f(x) = ax + b
grafik garis lurus
Kuadrat: f(x) = ax² + bx + c
titik puncak x = −b/2a
Rasional: f(x) = (ax + b)/(cx + d), syarat cx + d ≠ 0
Akar: f(x) = √g(x), syarat g(x) ≥ 0
Contoh: y = x² − 4x + 3 berpuncak di (2, −1). Domain √(2x − 6) adalah x ≥ 3.

3. Operasi aljabar fungsi
(f ± g)(x) = f(x) ± g(x)
(f·g)(x) = f(x)·g(x)
(f/g)(x) = f(x)/g(x), g(x) ≠ 0

4. Komposisi
(f∘g)(x) = f(g(x)): masukkan g ke dalam f. Urutan penting.
Contoh: f(x) = x², g(x) = x + 1: (f∘g)(x) = (x + 1)², sedangkan (g∘f)(x) = x² + 1.
Mencari fungsi penyusun: misalkan isi fungsi dalam sebagai u.
Contoh: (f∘g)(x) = 6x + 5 dan g(x) = 2x + 1. u = 2x + 1, x = (u − 1)/2, maka f(u)
= 3u + 2.
x

g(x)

f(g(x))

5. Invers
Invers membalik proses fungsi dan ada jika fungsinya bijektif. Langkah: tulis y =
f(x), nyatakan x dalam y, ganti y dengan x.
f(x) = ax + b → f⁻¹(x) = (x − b)/a
f(x) = (ax + b)/(cx + d) → f⁻¹(x) = (−dx + b)/(cx − a)
(f∘g)⁻¹ = g⁻¹∘f⁻¹
Contoh: f(x) = (2x + 1)/(x − 3) → f⁻¹(x) = (3x + 1)/(x − 2), x ≠ 2.', 'Matematika Peminatan/Fungsi_Komposisi_dan_Invers.pdf');

-- Matematika Peminatan: Fungsi Kuadrat
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Fungsi Kuadrat' FROM mata_pelajaran WHERE nama_mapel = 'Matematika Peminatan';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Fungsi Kuadrat', 'Definisi
f(x) = ax² + bx + c
a, b, c bilangan real dan a ≠ 0
Domain (daerah asal) adalah nilai x, range (daerah hasil) adalah nilai y = f(x) yang
dipasangkan dengan domain.
Diskriminan: D = b² − 4ac

Titik puncak (ekstrem)
xe = −b/2a = (x1 + x2)/2 (sumbu simetri)
ye = −D/4a = f(xe) (nilai ekstrem, stasioner, atau balik)

Sifat kurva
a > 0 parabola terbuka ke atas; a < 0 terbuka ke bawah. D > 0 memotong sumbu
X di dua titik, D = 0 menyinggung, D < 0 tidak memotong.
Definit positif: a > 0 dan D < 0
definit negatif: a < 0 dan D < 0
a > 0, D > 0

a > 0, D = 0

a > 0, D < 0

a < 0, D > 0

a < 0, D = 0

a < 0, D < 0

Menyusun persamaan parabola
Melalui tiga titik: y = ax² + bx + c
Memotong sumbu X di x1, x2 dan melalui satu titik: y = a(x − x1)(x − x2)
Puncak (xe, ye) dan melalui satu titik: y = a(x − xe)² + ye

Hubungan parabola dan garis
Parabola y = px² + qx + r dan garis y = mx + n disamakan:

px² + (q − m)x + (r − n) = 0
D > 0 berpotongan di dua titik, D = 0 bersinggungan di satu titik, D < 0 tidak
berpotongan.

2 titik potong

bersinggungan

tidak berpotongan', 'Matematika Peminatan/Fungsi_Kuadrat.pdf');

-- Matematika Wajib: Dimensi Tiga
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Dimensi Tiga' FROM mata_pelajaran WHERE nama_mapel = 'Matematika Wajib';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Dimensi Tiga', 'Kedudukan garis terhadap bidang
Garis pada bidang: paling sedikit dua titik garis berada pada bidang (sehingga
seluruh garis berada di bidang).
Garis sejajar bidang: ada minimal satu garis pada bidang yang sejajar dengannya.
Ini tidak berarti semua garis pada bidang sejajar dengannya.
Garis tegak lurus bidang: tegak lurus minimal dua garis yang berpotongan pada
bidang, sehingga tegak lurus semua garis pada bidang itu.

Kedudukan garis terhadap garis
Berimpit, berpotongan, sejajar, atau bersilangan.

Contoh: Pada kubus ABCD.EFGH: AB berpotongan dengan BC, sejajar DC, dan
bersilangan dengan FG. AB terletak pada bidang ABCD, menembus BCGF, dan
sejajar bidang CDHG.

Kedudukan bidang terhadap bidang
Berimpit, berpotongan, atau sejajar.
Contoh: ABCD berimpit dengan bidang ABC, berpotongan dengan BCGF, dan
sejajar dengan EFGH.

Proyeksi
Proyeksi titik P pada bidang V: tarik garis dari P tegak lurus V; titik tembusnya
adalah P''.
Proyeksi garis pada bidang V: ambil dua titik P dan Q pada garis, proyeksikan
menjadi P'' dan Q'', lalu hubungkan.
H

garis l

P''
proyeksi garis pada bidang

Jarak
Titik ke titik: panjang ruas garis penghubungnya. Titik ke garis dan titik ke bidang:
panjang ruas yang tegak lurus (hasil proyeksi).
Jarak terdekat = 1/3 diagonal ruang
jarak terjauh = 2/3 diagonal ruang
Berlaku pada kubus untuk jarak titik ujung diagonal AG ke bidang BDE atau CFH.

miring (c)
depan (a)

jarak

θ
diagonal ruang balok

samping (b)

selalu tegak lurus

Rumus dasar
Kubus rusuk r: diagonal sisi = r√2
diagonal ruang = r√3
Balok: diagonal ruang = √(p² + l² + t²)
Pythagoras: c² = a² + b²
a² = c² − b²
b² = c² − a²
Tripel Pythagoras: 3-4-5, 5-12-13, 7-24-25, 8-15-17.
Luas segitiga = ½ × alas × tinggi (alas dan tinggi tegak lurus)
L = ½ ab sin α

Sudut
sin θ = depan/miring
cos θ = samping/miring
tan θ = depan/samping
Aturan sinus: a/sin α = b/sin β
Aturan kosinus: x² = a² + b² − 2ab cos θ', 'Matematika Wajib/Dimensi_Tiga.pdf');

-- Matematika Wajib: Peluang
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Peluang' FROM mata_pelajaran WHERE nama_mapel = 'Matematika Wajib';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Peluang', 'Konsep dasar
P(A) = n(A)/n(S)
n(A) = banyaknya kejadian A, n(S) = banyaknya seluruh anggota ruang sampel.
0 ≤ P(A) ≤ 1
peluang komplemen: P(A'') = 1 − P(A)
Nilai 0 berarti mustahil, nilai 1 berarti pasti terjadi.

Kaidah pencacahan
Perkalian: n1 × n2 × ...
faktorial: n! = n(n−1)...1
Permutasi (urutan diperhatikan): P(n,r) = n!/(n−r)!
Kombinasi (urutan tidak diperhatikan): C(n,r) = n!/((n−r)! r!)
Contoh: Melempar 3 koin dan 1 dadu: n(S) = 2 × 2 × 2 × 6 = 48.

mulai

G
G
GG
diagram pohon 2 koin (A = angka, G = gambar)

Kejadian majemuk
Umum: P(A∪B) = P(A) + P(B) − P(A∩B)
Saling lepas: P(A∩B) = 0, sehingga P(A∪B) = P(A) + P(B)
Saling bebas: P(A∩B) = P(A) × P(B)
Bersyarat: P(A|B) = P(A∩B)/P(B)
P(B|A) = P(A∩B)/P(A)
Kata "atau" mengarah ke penjumlahan, kata "dan" pada kejadian bebas mengarah
ke perkalian.
Contoh: Peluang mengambil 2 kartu King dari 52 kartu: C(4,2)/C(52,2) = 1/221.

saling lepas

ada irisan: A∩B', 'Matematika Wajib/Peluang.pdf');

-- Sejarah: Perjuangan Mempertahankan Kemerdekaan
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Perjuangan Mempertahankan Kemerdekaan' FROM mata_pelajaran WHERE nama_mapel = 'Sejarah';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Perjuangan Mempertahankan Kemerdekaan', 'Submateri 1: Perjuangan Fisik
Latar belakang
Setelah Proklamasi 17 Agustus 1945, Indonesia belum sepenuhnya bebas dari ancaman kembalinya kekuasaan
Belanda. Kedatangan pasukan Sekutu yang diboncengi NICA menimbulkan ketegangan dan perlawanan di berbagai
daerah.
Bentuk perjuangan
Perjuangan fisik dilakukan melalui perlawanan rakyat dan tentara untuk mempertahankan kemerdekaan serta wilayah
Republik. Perjuangan ini menunjukkan semangat persatuan, keberanian, dan pengorbanan.
Peristiwa penting
Pertempuran Surabaya (10 November 1945): perlawanan besar rakyat Surabaya terhadap pasukan Sekutu. Tanggal
10 November kemudian diperingati sebagai Hari Pahlawan. Bandung Lautan Api (Maret 1946): pembumihangusan
sebagian wilayah Bandung oleh pejuang agar tidak dimanfaatkan pihak lawan. Agresi Militer Belanda I (1947) dan II
(1948): serangan Belanda terhadap wilayah Republik.
Dampak perjuangan fisik
Perlawanan menunjukkan kepada dunia bahwa rakyat Indonesia bersungguh-sungguh mempertahankan kemerdekaan.
Namun, konflik juga menimbulkan korban dan kerusakan sehingga diperlukan upaya diplomasi.

Submateri 2: Perjuangan Diplomasi
Pengertian dan tujuan
Diplomasi adalah usaha memperjuangkan kepentingan negara melalui perundingan dan kesepakatan. Indonesia
menggunakan jalur ini untuk memperoleh pengakuan kedaulatan dan menghentikan konflik.
Perundingan Linggarjati (1946)
Belanda mengakui secara de facto wilayah Republik Indonesia yang meliputi Jawa, Madura, dan Sumatra. Perundingan
ini menjadi salah satu langkah awal pengakuan terhadap Republik.
Perjanjian Renville (1948)
Perundingan menghasilkan garis demarkasi yang dikenal sebagai Garis Van Mook. Hasilnya dinilai merugikan Republik
karena wilayah kekuasaan Republik menjadi semakin terbatas.
Konferensi Meja Bundar (1949)
KMB menghasilkan kesepakatan penyerahan kedaulatan kepada Republik Indonesia Serikat. Penyerahan kedaulatan
dilaksanakan pada 27 Desember 1949.
Kesimpulan
Perjuangan fisik dan diplomasi saling melengkapi. Perjuangan fisik mempertahankan keberadaan Republik, sedangkan
diplomasi memperkuat posisi Indonesia dalam hubungan internasional.
Catatan belajar: Pahami pengertian, ciri, faktor, contoh, dan hubungan antarkonsep. Untuk akuntansi, latih kembali aturan
debit-kredit dan bentuk jurnal dengan angka yang berbeda.
Materi ini merupakan ringkasan belajar umum kelas 12. Sesuaikan pendalaman dengan buku paket dan arahan guru di sekolah.

Materi Ringkas Kelas 12 SMA

Halaman 1', 'Sejarah/Sejarah_Materi_1_-_Perjuangan_Mempertahankan_Kemerdekaan.pdf');

-- Sejarah: Perkembangan Demokrasi di Indonesia
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Perkembangan Demokrasi di Indonesia' FROM mata_pelajaran WHERE nama_mapel = 'Sejarah';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Perkembangan Demokrasi di Indonesia', 'Submateri 1: Periode Demokrasi Indonesia
Pengertian demokrasi
Demokrasi adalah sistem pemerintahan yang menempatkan rakyat sebagai pemegang kedaulatan. Rakyat
berpartisipasi secara langsung atau melalui wakil yang dipilih.
Demokrasi Parlementer (1950–1959)
Dalam sistem ini kabinet bertanggung jawab kepada parlemen. Pergantian kabinet berlangsung relatif sering karena
dinamika dukungan politik di parlemen.
Demokrasi Terpimpin (1959–1965)
Dimulai setelah Dekret Presiden 5 Juli 1959. Kekuasaan politik semakin terpusat pada Presiden dan peran
lembaga-lembaga politik mengalami perubahan.
Orde Baru (1966–1998)
Pemerintahan menekankan stabilitas politik dan pembangunan ekonomi. Namun, kebebasan politik dan pers dibatasi
serta kekuasaan berlangsung terpusat.
Reformasi (1998–sekarang)
Ditandai perubahan politik setelah pengunduran diri Presiden Soeharto pada 21 Mei 1998. Perubahan meliputi
kebebasan pers, pemilu lebih terbuka, dan penguatan lembaga demokrasi.

Submateri 2: Prinsip, Peristiwa, dan Tantangan Demokrasi
Peristiwa Reformasi 1998
Krisis ekonomi dan tuntutan perubahan politik mendorong demonstrasi mahasiswa serta masyarakat. Presiden
Soeharto mengundurkan diri pada 21 Mei 1998 dan digantikan B. J. Habibie.
Prinsip demokrasi
Prinsip demokrasi meliputi kedaulatan rakyat, pemilu yang jujur dan adil, persamaan di hadapan hukum, kebebasan
berpendapat sesuai aturan, perlindungan hak asasi manusia, serta pengawasan terhadap kekuasaan.
Lembaga dan partisipasi
Rakyat dapat berpartisipasi melalui pemilu, menyampaikan aspirasi, mengikuti musyawarah, mengawasi kebijakan
publik, dan terlibat dalam organisasi masyarakat.
Tantangan demokrasi
Tantangan demokrasi antara lain politik uang, penyebaran hoaks, intoleransi, rendahnya partisipasi bermakna, korupsi,
dan penyalahgunaan kekuasaan.
Upaya menjaga demokrasi
Meningkatkan literasi politik dan digital, menghargai perbedaan pendapat, memeriksa kebenaran informasi, menaati
hukum, serta mengawasi jalannya pemerintahan.
Catatan belajar: Pahami pengertian, ciri, faktor, contoh, dan hubungan antarkonsep. Untuk akuntansi, latih kembali aturan
debit-kredit dan bentuk jurnal dengan angka yang berbeda.
Materi ini merupakan ringkasan belajar umum kelas 12. Sesuaikan pendalaman dengan buku paket dan arahan guru di sekolah.

Materi Ringkas Kelas 12 SMA

Halaman 1', 'Sejarah/Sejarah_Materi_2_-_Perkembangan_Demokrasi_di_Indonesia.pdf');

-- Sosiologi: Perubahan Sosial
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Perubahan Sosial' FROM mata_pelajaran WHERE nama_mapel = 'Sosiologi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Perubahan Sosial', 'Submateri 1: Konsep dan Bentuk Perubahan Sosial
Pengertian
Perubahan sosial adalah perubahan pada struktur, pola hubungan, nilai, norma, atau lembaga sosial dalam masyarakat
dari waktu ke waktu.
Perubahan evolusi dan revolusi
Evolusi berlangsung secara bertahap dalam waktu relatif lama. Revolusi berlangsung cepat dan membawa perubahan
mendasar pada kehidupan masyarakat.
Perubahan kecil dan besar
Perubahan kecil tidak banyak memengaruhi struktur sosial, misalnya perubahan model pakaian. Perubahan besar
berdampak luas, misalnya industrialisasi yang mengubah pola pekerjaan dan permukiman.
Perubahan direncanakan dan tidak direncanakan
Perubahan direncanakan dilakukan melalui program atau kebijakan tertentu. Perubahan tidak direncanakan terjadi
tanpa perencanaan, misalnya perubahan pola kehidupan akibat bencana.
Contoh
Penggunaan layanan belanja daring mengubah cara masyarakat membeli barang, pola kerja kurir, dan kebiasaan
transaksi.

Submateri 2: Faktor Penyebab dan Dampak Perubahan Sosial
Faktor internal
Faktor dari dalam masyarakat meliputi perubahan jumlah penduduk, penemuan baru, konflik sosial, dan
pemberontakan atau revolusi.
Faktor eksternal
Faktor dari luar masyarakat meliputi bencana alam, peperangan, dan pengaruh kebudayaan masyarakat lain.
Faktor pendorong
Pendidikan yang maju, kontak dengan budaya lain, sikap terbuka, toleransi, dan orientasi ke masa depan dapat
mendorong perubahan sosial.
Faktor penghambat
Sikap tradisional yang tertutup, prasangka terhadap hal baru, kepentingan yang telah tertanam kuat, serta keterbatasan
hubungan dengan masyarakat lain dapat menghambat perubahan.
Dampak perubahan sosial
Dampak positif meliputi kemajuan teknologi, efisiensi, dan terbukanya kesempatan. Dampak negatif dapat berupa
kesenjangan, disorganisasi sosial, lunturnya nilai tertentu, dan konflik.
Catatan belajar: Pahami pengertian, ciri, faktor, contoh, dan hubungan antarkonsep. Untuk akuntansi, latih kembali aturan
debit-kredit dan bentuk jurnal dengan angka yang berbeda.
Materi ini merupakan ringkasan belajar umum kelas 12. Sesuaikan pendalaman dengan buku paket dan arahan guru di sekolah.

Materi Ringkas Kelas 12 SMA

Halaman 1', 'Sosiologi/Sosiologi_Materi_1_-_Perubahan_Sosial.pdf');

-- Sosiologi: Globalisasi dan Ketimpangan Sosial
INSERT INTO topik (id_mapel, nama_topik) SELECT id_mapel, 'Globalisasi dan Ketimpangan Sosial' FROM mata_pelajaran WHERE nama_mapel = 'Sosiologi';
INSERT INTO materi (id_topik, judul, isi, file_pdf) VALUES (LAST_INSERT_ID(), 'Globalisasi dan Ketimpangan Sosial', 'Submateri 1: Globalisasi
Pengertian
Globalisasi adalah proses meningkatnya keterhubungan antarwilayah dan masyarakat dunia melalui arus informasi,
teknologi, manusia, barang, jasa, dan budaya.
Globalisasi ekonomi
Perdagangan dan investasi lintas negara membuat barang, jasa, dan modal bergerak melintasi batas negara. Kondisi
ini membuka pasar, tetapi juga meningkatkan persaingan.
Globalisasi teknologi dan informasi
Internet dan komunikasi digital mempercepat penyebaran informasi serta memudahkan pembelajaran dan kerja sama
jarak jauh.
Globalisasi budaya
Pertukaran budaya terlihat melalui musik, film, makanan, bahasa, dan gaya hidup. Masyarakat dapat mengenal budaya
lain sekaligus perlu menjaga budaya lokal.
Dampak globalisasi
Dampak positif meliputi akses informasi, inovasi, peluang kerja sama, dan pasar lebih luas. Dampak negatif meliputi
konsumtivisme, kesenjangan akses teknologi, persaingan tidak seimbang, dan tekanan terhadap budaya lokal.

Submateri 2: Ketimpangan Sosial
Pengertian
Ketimpangan sosial adalah kondisi ketika akses terhadap sumber daya, kesempatan, pendapatan, pendidikan, atau
layanan tidak terbagi secara merata di masyarakat.
Bentuk ketimpangan
Ketimpangan dapat terjadi dalam bidang ekonomi, pendidikan, kesehatan, akses teknologi, gender, maupun
pembangunan antarwilayah.
Faktor penyebab
Penyebabnya antara lain perbedaan sumber daya, kesempatan kerja, kualitas pendidikan, akses infrastruktur, kondisi
geografis, dan kebijakan yang belum merata.
Dampak ketimpangan
Ketimpangan dapat membatasi mobilitas sosial, meningkatkan kemiskinan, menimbulkan kecemburuan sosial, dan
memicu konflik apabila tidak ditangani.
Upaya mengurangi ketimpangan
Memperluas akses pendidikan dan kesehatan, meningkatkan keterampilan, membangun infrastruktur secara merata,
memperkuat perlindungan pekerja, serta mendorong kebijakan publik yang adil dan inklusif.
Catatan belajar: Pahami pengertian, ciri, faktor, contoh, dan hubungan antarkonsep. Untuk akuntansi, latih kembali aturan
debit-kredit dan bentuk jurnal dengan angka yang berbeda.
Materi ini merupakan ringkasan belajar umum kelas 12. Sesuaikan pendalaman dengan buku paket dan arahan guru di sekolah.

Materi Ringkas Kelas 12 SMA

Halaman 1', 'Sosiologi/Sosiologi_Materi_2_-_Globalisasi_dan_Ketimpangan_Sosial.pdf');

COMMIT;
