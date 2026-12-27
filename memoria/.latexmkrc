$pdf_mode = 1;
$out_dir = 'build';
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$biber = 'biber %O %B';
$clean_ext = 'acn acr alg glg glo gls ist run.xml bcf synctex.gz';
