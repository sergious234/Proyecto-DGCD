MAIN = main.tex
BUILD_DIR = build
OUTPUT_PDF = memoria_cpd_uhu.pdf

.PHONY: all watch clean distclean

all:
	latexmk $(MAIN)
	cp $(BUILD_DIR)/main.pdf $(OUTPUT_PDF)

watch:
	latexmk -pvc $(MAIN)

clean:
	latexmk -c $(MAIN)

distclean:
	rm -rf $(BUILD_DIR) $(OUTPUT_PDF)
