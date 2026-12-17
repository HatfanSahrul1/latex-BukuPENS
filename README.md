# Buku Proyek Akhir PENS

Source LaTeX buku/proposal Proyek Akhir **"Pengembangan Sistem Deteksi Ekspresi dan Voice sebagai Post-Game Affective Analytic"**, Hatfan Sahrul Ramadhan (5223600004), Program Studi Sarjana Terapan Teknologi Game, Politeknik Elektronika Negeri Surabaya.

## Kebutuhan

- TeX Live dengan `pdflatex`, `bibtex`, dan `latexmk`
- Paket TeX Live tambahan (Arch Linux):

  ```bash
  sudo pacman -S texlive-basic texlive-latex texlive-latexrecommended texlive-latexextra \
                 texlive-fontsrecommended texlive-fontsextra texlive-pictures \
                 texlive-bibtexextra texlive-binextra texlive-plaingeneric texlive-publishers
  ```

  Di Debian/Ubuntu cukup `sudo apt install texlive-full latexmk`.

## Cara build

Jalankan dari folder root project:

```bash
latexmk
```

Hasilnya **`build/buku.pdf`**. Semua file sementara (`.aux`, `.log`, `.toc`, dll.) juga ada di folder `build/`, jadi folder utama tetap bersih. Pengaturannya ada di `.latexmkrc`.

| Perintah | Fungsi |
|---|---|
| `latexmk` | Build PDF ke `build/buku.pdf` |
| `latexmk -pvc` | Build ulang otomatis setiap kali file disimpan (berhenti dengan `Ctrl+C`) |
| `latexmk -c` | Hapus file sementara, PDF tetap ada |
| `latexmk -C` | Hapus semua hasil build, termasuk PDF |

Kalau build bermasalah (misalnya sitasi tampil `[?]`), bersihkan lalu build ulang dengan `latexmk -C && latexmk`. Pesan error bisa dicari dengan `grep "^!" build/buku.log`.

## Struktur folder

```
buku.tex                 # file utama (urutan halaman)
config/settings.tex      # judul, nama, NRP, dosen pembimbing, penguji, tanggal
src/00-frontMatter/      # abstrak, abstract, kata pengantar, pernyataan
src/01-body/             # bab1.tex, bab2.tex, bab3.tex
references.bib           # daftar pustaka (gaya IEEE, dirujuk dengan \citep{kunci})
assets/gambar/           # gambar untuk isi buku
assets/logo/             # logo dan latar sampul
_internals/              # style template PENS dan sampul (jarang perlu diubah)
build/                   # hasil build (tidak di-commit)
```
