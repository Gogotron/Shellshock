MAIN=main

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex logo.pdf main.bib
	pdflatex -shell-escape -interaction=batchmode $^
	biber main
	pdflatex -shell-escape -interaction=batchmode $^

clean:
	rm -rf $(MAIN).pdf *.aux *.log *.out *.toc *.pyg *.pygmented *.nav *.vrb *.snm texput.fls _minted-$(MAIN) *.bbl *.run.xml *.bcf *.blg

.PHONY: all clean force
