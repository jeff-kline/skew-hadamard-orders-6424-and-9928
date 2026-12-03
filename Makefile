.PHONY: paper verify
export SOURCE_DATE_EPOCH = 1796179200
export FORCE_SOURCE_DATE = 1
export TZ = UTC

paper:
	@mkdir -p build
	pdflatex -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	pdflatex -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	cp build/main.pdf paper/main.pdf

verify:
	sh verify.sh
