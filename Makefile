LATEXMK ?= latexmk
BUILD_DIR ?= .build
SAMPLE_DIR ?= sample

.PHONY: all clean
all:
	@command -v $(LATEXMK) >/dev/null 2>&1 || { echo "latexmk tidak ditemukan. Pasang distribusi LaTeX dengan XeLaTeX, latexmk, dan Biber; lihat README.md."; exit 1; }
	@mkdir -p $(BUILD_DIR) $(SAMPLE_DIR)
	$(LATEXMK) -outdir=$(BUILD_DIR) -xelatex -interaction=nonstopmode -file-line-error main.tex
	cp $(BUILD_DIR)/main.pdf $(SAMPLE_DIR)/main.pdf

clean:
	$(LATEXMK) -C -outdir=$(BUILD_DIR) main.tex
	rm -rf $(BUILD_DIR)
