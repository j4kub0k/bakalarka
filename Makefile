export TEXINPUTS=../tex//:

all: thesis.pdf abstract-cs.pdf abstract-en.pdf

# LaTeX je potreba spustit nekolikrat, aby spravne spocital odkazy
thesis.pdf: thesis.tex $(wildcard *.tex) literatura.bib
	pdflatex $<
	bibtex thesis
	pdflatex $<
	pdflatex $<

abstract-cs.pdf: abstract-cs.tex metadata.tex macros.tex xmp.tex
	pdflatex $<

abstract-en.pdf: abstract-en.tex metadata.tex macros.tex xmp.tex
	pdflatex $<

clean:
	rm -f *.aux *.bbl *.blg *.lof *.log *.lot *.out *.toc *.xmpdata *.xmpi
	rm -f thesis.pdf abstract-cs.pdf abstract-en.pdf
