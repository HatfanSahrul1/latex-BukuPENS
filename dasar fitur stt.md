# Pembelaan: Mengapa Sistem Perlu *Speech-to-Text* dan Analisis Sentimen?

Catatan persiapan sidang/bimbingan untuk PA *"Pengembangan Sistem Deteksi Ekspresi dan Voice sebagai Post-Game Affective Analytic"*.
Semua rujukan di bawah sudah ada di `references.bib` (kunci BibTeX ditulis di daftar rujukan paling bawah).

---

## 1. Jawaban singkat (versi 30 detik)

> Ekspresi wajah hanya memberi tahu **apa** yang dirasakan pemain, misalnya marah, terkejut, atau netral. Ekspresi wajah tidak memberi tahu **tentang apa** dan **kenapa**. Padahal laporan *post-game* dibuat untuk pengembang, dan pengembang butuh tahu bagian *game* mana yang harus diperbaiki.
> Ucapan spontan pemain, seperti "kontrolnya susah banget" atau "wah bosnya keren", berisi informasi itu. *Speech-to-Text* (STT) diperlukan agar ucapan tersebut bisa diolah komputer menjadi teks. Analisis sentimen diperlukan agar teks itu punya label terstruktur (positif/negatif/netral) yang bisa disinkronkan dengan log ekspresi berdasarkan *timestamp*.
> Jadi kedua fitur ini bukan tambahan. Keduanya adalah **modalitas kedua** yang membuat hasil deteksi ekspresi bisa ditafsirkan dan ditindaklanjuti (Lian dkk., 2023; Yannakakis & Melhart, 2023).

---

## 2. Hubungannya dengan *Post-Game Affective Analytics*

*Affective game computing* membagi proses afektif dalam *game* menjadi empat fase: *elicitation*, *sensing*, *detection*, dan *adaptation* (Yannakakis & Melhart, 2023). Sistem ini mengganti fase *adaptation* (*real-time*) dengan **analisis pasca-bermain**. Pemetaan fitur ke tiap fase:

| Fase (Yannakakis & Melhart, 2023) | Kanal visual | Kanal verbal (fitur yang dibela) |
|---|---|---|
| *Elicitation* (momen *gameplay* memicu respons) | — | — |
| *Sensing* (menangkap data afektif) | Kamera → *frame* wajah | Mikrofon → *voice* → **STT → transkrip** |
| *Detection* (mengenali kondisi afektif) | FER → label emosi | **Analisis sentimen → label positif/negatif/netral** |
| Pemanfaatan pasca-bermain | Log emosi | Transkrip + sentimen → sinkronisasi → laporan LLM |

Tanpa STT dan sentimen, kanal verbal hilang. Sistem pun kembali menjadi FER biasa yang hanya diberi *timestamp*, dan kata "*Analytics*" di judul jadi lemah karena tidak ada konteks yang dianalisis.

---

## 3. Argumen utama mengapa fitur ini **diperlukan**

### Argumen 1: Ekspresi wajah ambigu dan butuh konteks

Buku ini sendiri (Bab I dan Bab II) sudah menyatakan bahwa ekspresi yang sama bisa punya makna berbeda. Ekspresi netral bisa berarti fokus, bingung, atau bosan. Ekspresi terkejut bisa berarti takut, tertantang, atau senang (Kopalidis dkk., 2024). Ucapan pemain adalah sumber konteks paling langsung untuk memisahkan makna-makna itu:

| Ekspresi (FER) | Ucapan (STT) | Sentimen | Tafsiran untuk pengembang |
|---|---|---|---|
| Netral | "ini maksudnya ke mana sih?" | Negatif | **Bingung**, petunjuk level kurang jelas |
| Netral | "oke, tinggal satu lagi" | Netral | **Fokus**, alur berjalan baik |
| Terkejut | "anjir, kaget!" lalu "keren sih" | Positif | Kejutan **diterima baik** |
| Terkejut | "lho kok mati, nggak adil" | Negatif | Kejutan **menimbulkan frustrasi** |
| Marah | "musuhnya kebanyakan" | Negatif | Kemungkinan **kesulitan tidak seimbang** |

Tanpa kolom kedua dan ketiga, keempat baris pertama hanya akan terbaca "netral" dan "terkejut".

### Argumen 2: Ucapan memberi tahu "tentang apa" (objek emosi)

FER tidak punya informasi mengenai **objek** emosinya. Ucapan pemain menyebut objeknya secara eksplisit, misalnya "kontrolnya", "bosnya", "*puzzle*-nya", atau "musiknya". Inilah yang membuat laporan *post-game* bisa ditindaklanjuti (*actionable*). Data *gameplay* hanya menunjukkan apa yang **dilakukan** pemain, bukan apa yang **dirasakan** (Su dkk., 2021), dan FER pun hanya memberi label emosi. Jadi kanal verbal adalah satu-satunya kanal di sistem ini yang menjawab pertanyaan "kenapa".

Kajian Croissant dkk. (2024) memakai *appraisal* berbasis bahasa untuk memodelkan emosi agen *game*. Kajian itu dapat dikutip untuk menunjukkan bahwa emosi dalam konteks *game* memang dapat dinilai dari penilaian (*appraisal*) terhadap peristiwa yang diungkapkan dalam bahasa.

### Argumen 3: Kuesioner/wawancara pasca-bermain bergantung pada ingatan

Metode kuesioner, wawancara, dan observasi bergantung pada ingatan dan kemampuan pemain menjelaskan ulang pengalamannya (Yannakakis & Melhart, 2023). STT menangkap komentar pemain **saat momen itu terjadi** dan disertai *timestamp*. Hasilnya adalah "wawancara" yang terekam otomatis selama bermain, bukan rekonstruksi setelah bermain.

### Argumen 4: Multimodal lebih lengkap daripada satu modalitas

Survei *multimodal emotion recognition* menempatkan **wajah, *speech*, dan teks** sebagai modalitas utama. Survei itu juga menunjukkan bahwa penggabungannya memberi pemahaman emosi yang lebih kaya daripada satu modalitas saja (Lian dkk., 2023). Temuan serupa ada pada Pan dkk. (2024). Teks hasil STT adalah modalitas **teks** pada kerangka Lian dkk. tersebut.

### Argumen 5: Cadangan ketika kanal wajah gagal

FER sensitif terhadap pencahayaan, pose kepala, *occlusion*, dan resolusi (Kopalidis dkk., 2024). Di dalam sesi bermain, pemain sering menunduk, memalingkan wajah, atau menutup mulut. Kajian *multimodal fusion* pada data berkualitas rendah menekankan bahwa modalitas lain membantu menjaga keandalan ketika satu modalitas *noisy* atau hilang (Zhang dkk., 2024). Pada momen ketika wajah tidak terdeteksi, transkrip tetap memberi sinyal afektif.

### Argumen 6: STT adalah syarat teknis, bukan pilihan

Ada tiga hal yang membuat STT wajib:
- Model analisis sentimen (misalnya IndoBERT) bekerja pada **teks**, sehingga audio harus diubah menjadi teks dulu (Sumartha dkk., 2025; Yulianti dkk., 2023).
- LLM penyusun laporan juga bekerja pada **teks**. Kutipan ucapan pemain di dalam laporan, misalnya *"pada menit 03:12 pemain berkata '...'"*, adalah bukti yang membuat laporan kredibel (Jin dkk., 2024).
- Penelitian berbahasa Indonesia sudah menunjukkan *pipeline* **transkripsi audio → analisis sentimen** dapat dipakai (Suhendar dkk., 2025). Whisper juga sudah diteliti untuk Bahasa Indonesia (Radford dkk., 2023; Fathony dkk., 2025).

### Argumen 7: Sentimen membuat teks bisa disinkronkan dan dihitung

Transkrip mentah sulit dibandingkan secara otomatis dengan log emosi. Label sentimen mengubah teks bebas menjadi **variabel kategorikal** yang setara dengan label emosi FER. Dengan begitu kedua kanal bisa digabung dengan *late fusion* berbasis *timestamp* (Jiao dkk., 2024; Li & Tang, 2024), misalnya untuk menandai momen "marah + negatif" sebagai kandidat frustrasi. Pendekatan *deep learning* untuk sentimen juga sudah mampu menangkap konteks kalimat, tidak hanya kata kunci (Islam dkk., 2024).

---

## 4. "Kenapa tidak memakai intonasi/nada suara?"

Ini kemungkinan besar pertanyaan penguji. Jawaban yang disarankan:

1. **Informasi yang dibutuhkan pengembang ada pada isi ucapan, bukan nadanya.** Intonasi hanya bisa memberi tahu pemain sedang tegang atau bersemangat, dan tetap tidak memberi tahu *tentang apa*. Informasi intensitas atau *arousal* itu sebagian sudah ditangkap oleh kanal wajah. Isi ucapan memberi informasi yang **saling melengkapi** (objek + arah sentimen), bukan informasi yang tumpang tindih dengan wajah.
2. **Kondisi audio *gameplay* tidak ideal untuk analisis prosodi.** Rekaman bercampur suara *game*, ketukan *keyboard*/*controller*, dan kualitas mikrofon yang beragam. Data berkualitas rendah menurunkan keandalan fusi multimodal (Zhang dkk., 2024). Model STT modern seperti Whisper dilatih pada data skala besar dan beragam sehingga cukup *robust* terhadap kondisi semacam itu (Radford dkk., 2023).
3. **Kematangan teknologi untuk Bahasa Indonesia.** Analisis sentimen teks Bahasa Indonesia sudah matang dengan model seperti IndoBERT (Sumartha dkk., 2025; Yulianti dkk., 2023), dan *pipeline* transkrip → sentimen sudah terbukti (Suhendar dkk., 2025). Proyek ini juga berfokus pada **integrasi sistem dan penyajian laporan**, bukan pelatihan model baru (lihat Batasan Masalah).
4. **Desain modular memungkinkan kanal prosodi ditambahkan nanti.** Karena memakai *late fusion*, modul emosi dari sinyal suara bisa ditambahkan sebagai modul ketiga tanpa melatih ulang modul lain (Jiao dkk., 2024). Penelitian seperti Atmaja dkk. (2022) menunjukkan emosi juga bisa dikenali dari representasi suara, sehingga ini **saran pengembangan selanjutnya** yang wajar, bukan kekurangan desain.

Kalimat penutup yang bisa dipakai:

> "Intonasi menjawab *seberapa kuat* emosi pemain, sedangkan transkrip menjawab *tentang apa* emosi itu. Untuk laporan evaluasi desain *game*, pertanyaan kedua yang lebih dibutuhkan pengembang, dan intensitas sudah sebagian diwakili ekspresi wajah."

---

## 5. Pertanyaan lanjutan yang mungkin muncul

**T: Bagaimana kalau pemain diam saja, tidak bicara?**
J: Segmen tanpa ucapan diberi status "tidak ada data verbal", dan interpretasi kembali hanya ke FER. Untuk meningkatkan data verbal, pemain bisa diminta berkomentar bebas selama bermain (instruksi *playtest*). Jawaban ini sekaligus menunjukkan bahwa sistem tetap berfungsi walau satu kanal kosong (Zhang dkk., 2024).

**T: Sentimen itu bukan emosi. Kenapa disebut afektif?**
J: Betul, sentimen adalah kecenderungan positif/negatif, bukan kategori emosi. Karena itu sentimen dipakai sebagai **pendukung interpretasi** ekspresi, bukan pengganti (sesuai Bab II subbab Analisis Sentimen). Valensi (positif/negatif) adalah salah satu dimensi afektif, sehingga relevan untuk *affective analytics*.

**T: STT Bahasa Indonesia kan sering salah?**
J: Ya, *Word Error Rate* bahasa Indonesia masih menjadi tantangan (Fathony dkk., 2025). Mitigasinya: lingkungan cukup terkontrol, mikrofon dekat pemain, dan akurasi STT diukur pada Bab Eksperimen. Analisis sentimen tingkat kalimat juga relatif toleran terhadap salah ketik kecil karena yang dibutuhkan adalah arah sentimen, bukan transkrip sempurna.

**T: Kenapa tidak langsung memasukkan audio ke LLM saja?**
J: Sistem dirancang modular. Setiap modul (STT, sentimen, sinkronisasi) menghasilkan log JSON yang bisa diperiksa dan diuji terpisah, sedangkan LLM hanya menyusun narasi dari data terstruktur (Batasan Masalah: LLM bukan model deteksi). Cara ini membuat hasil bisa ditelusuri ulang dan tidak sepenuhnya bergantung pada *black box*.

---

## 6. Hal yang perlu diwaspadai

- **Atmaja dkk. (2022)** pada dasarnya membahas sentimen/emosi dari **representasi akustik** suara, bukan dari teks transkrip. Jangan memakainya sebagai rujukan utama untuk "sentimen dari transkrip". Untuk klaim itu, pakai **Suhendar dkk. (2025)**, **Sumartha dkk. (2025)**, **Yulianti dkk. (2023)**, dan **Islam dkk. (2024)**. Atmaja lebih tepat dipakai pada argumen "prosodi sebagai pengembangan selanjutnya" (Bagian 4 poin 4). Kalimat di Bab I yang mengutip Atmaja untuk "sinyal suara maupun representasi tekstualnya" sebaiknya dicek ulang ke papernya.
- Jumlah kelas emosi di buku belum konsisten (6 di Batasan Masalah, 5 di teks 3.2.4, 6 di Tabel 3.3). Penguji bisa menyambar ini saat membahas tabel tafsiran ekspresi × sentimen.
- Argumen "*think-aloud*/komentar spontan" akan lebih kuat bila ditambah satu rujukan metodologi *playtesting* atau *think-aloud protocol*. Saat ini belum ada rujukan seperti itu di `references.bib`.

---

## Daftar rujukan yang dipakai (kunci BibTeX)

| Rujukan | Kunci di `references.bib` | Dipakai untuk |
|---|---|---|
| Yannakakis & Melhart, 2023 | `yannakakisAffectiveGameComputing2023` | Kerangka fase afektif; kelemahan kuesioner |
| Su dkk., 2021 | `suComprehensiveReviewClassification2021` | Data *gameplay* ≠ perasaan pemain |
| Kopalidis dkk., 2024 | `kopalidisAdvancesFacialExpression2024` | Keterbatasan & ambiguitas FER |
| Radford dkk., 2023 | `radfordRobustSpeechRecognition2023` | Whisper, STT yang *robust* |
| Fathony dkk., 2025 | `fathonyOptimisasiWhisperSpeechtoText2025` | STT Bahasa Indonesia & WER |
| Atmaja dkk., 2022 | `atmajaSentimentAnalysisEmotion2022` | Emosi dari suara (pengembangan prosodi) |
| Islam dkk., 2024 | `islamChallengesFutureDeep2024` | Sentimen berbasis *deep learning* |
| Sumartha dkk., 2025 | `sumarthaImplementasiIndoBERTUntuk2025` | IndoBERT untuk sentimen |
| Yulianti dkk., 2023 | `yuliantiSentimentAnalysisTweets2023` | IndoBERT untuk sentimen |
| Suhendar dkk., 2025 | `suhendarAnalisisSentimenHasil2025` | **Transkripsi audio → sentimen** (paling relevan) |
| Lian dkk., 2023 | `lianSurveyDeepLearningBased2023` | Wajah + *speech* + teks sebagai modalitas |
| Pan dkk., 2024 | `panMultimodalEmotionRecognition2024` | Multimodal > unimodal |
| Jiao dkk., 2024 | `jiaoComprehensiveSurveyDeep2024` | *Late fusion*, modularitas |
| Li & Tang, 2024 | `liMultimodalAlignmentFusion2024` | Sinkronisasi/penyelarasan antar modalitas |
| Zhang dkk., 2024 | `zhangMultimodalFusionLowQuality2024` | Modalitas cadangan saat data buruk |
| Jin dkk., 2024 | `jinComprehensiveSurveyProcessOriented2024` | LLM menyusun ringkasan dari teks |
| Croissant dkk., 2024 | `croissantAppraisalBasedChainofEmotionArchitecture2024` | Emosi dinilai dari bahasa (*appraisal*) dalam *game* |
