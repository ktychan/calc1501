LATEXMK=latexmk -halt-on-error -interaction=nonstopmode
COURSE="Calc_1501B_W26"

.PHONY: all clean standalones main publish

all: publish

clean:
	rm -rf **/.aux
	rm -rf **/*.synctex.gf
	rm -rf publish

standalones: 
	${LATEXMK} standalones/*.tex

slides:
	${LATEXMK} -jobname="${COURSE}_%A" slides.tex polls.tex

main: standalones
	rm -rf publish/*.tex
	mkdir -p publish
	${LATEXMK} main.tex
	${LATEXMK} -g -jobname="${COURSE}_%A" main.tex

publish: main
	${LATEXMK} -jobname="${COURSE}_%A" publish/*.tex
