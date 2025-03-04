MAIN=main

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex logo.pdf
	pdflatex -shell-escape -interaction=batchmode $^

clean:
	rm -rf $(MAIN).pdf *.aux *.log *.out *.toc *.pyg *.pygmented *.nav *.vrb *.snm texput.fls _minted-$(MAIN)

.PHONY: all clean force
