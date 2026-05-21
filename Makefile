include ./guidednotes/Makefile
COURSE="Calc_1501B_W26"

slides:
	${LATEXMK} -jobname="${COURSE}_%A" slides.tex polls.tex
