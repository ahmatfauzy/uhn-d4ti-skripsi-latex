LATEXMK ?= latexmk

.PHONY: all clean
all:
	@command -v $(LATEXMK) >/dev/null 2>&1 || { echo "latexmk tidak ditemukan. Pasang distribusi LaTeX dengan XeLaTeX, latexmk, dan Biber; lihat README.md."; exit 1; }
	$(LATEXMK) -xelatex -interaction=nonstopmode -file-line-error main.tex

clean:
	$(LATEXMK) -C main.tex
