all:
	pdflatex sommaire
	bibtex sommaire
	bibtex web
	@if grep -q '^\\bibdata' mine.aux; then bibtex mine; fi
	pdflatex sommaire
	pdflatex sommaire
	@if grep -q 'Rerun to get cross-references right' sommaire.log; then pdflatex sommaire; fi

clean:
	rm -f *.aux *.bbl *.lbl *.loa *.loe *.lof *.log *.maf *.mlf* *.mlt* *.mtc* *.toc *.blg
