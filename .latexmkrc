# Build: latexmk        -> build/buku.pdf
# Bersihkan: latexmk -c (file sementara) / latexmk -C (semua, termasuk PDF)
@default_files = ('buku.tex');
$out_dir = 'build';       # semua hasil build (PDF, .aux, .log, ...) masuk ke build/
$pdf_mode = 1;            # pdflatex
$bibtex_use = 2;          # jalankan bibtex bila references.bib ada
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$clean_ext = 'synctex.gz glo gls glg ist acn acr alg run.xml bbl';
