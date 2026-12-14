IN_CONTAINER=$(shell if test -f /.dockerenv || test -f /run/.containerenv || grep -Eq '(docker|containerd|kubepods|libpod)' /proc/1/cgroup 2>/dev/null; then echo yes; else echo no; fi)
USE_DOCKER?=$(if $(filter yes,$(IN_CONTAINER)),no,yes)
DOCKER_IMAGE=ghcr.io/being24/latex-docker:latest

ifeq "$(OS)" "Windows_NT"
	UIDOPT=
else
	UNAME=$(shell uname)
	ifeq "$(UNAME)" "Linux"
		UIDOPT=-u $(shell id -u):$(shell id -g)
	else
		UIDOPT=
	endif
endif

DOCKER_CMD=docker run --rm $(UIDOPT) -v $(CURDIR):/workdir -w /workdir $(DOCKER_IMAGE)

ifeq "$(USE_DOCKER)" "yes"
	LATEXMK_CMD=$(DOCKER_CMD) latexmk
else
	LATEXMK_CMD=latexmk
endif

DIST_ZIP=CSS2027_latex_template.zip
DIST_FILES=css2027.cls main.tex bibliography.bbx references.bib .latexmkrc .devcontainer/devcontainer.json figures/dummy.pdf README.md LICENSE

.DEFAULT_GOAL := pdf

.PHONY: pdf pdf-uplatex pdf-lualatex zip clean

pdf:
	$(LATEXMK_CMD) main.tex

pdf-uplatex:
	$(LATEXMK_CMD) -pdfdvi main.tex

pdf-lualatex:
	$(LATEXMK_CMD) -lualatex main.tex

zip:
	rm -f $(DIST_ZIP)
	zip -r $(DIST_ZIP) $(DIST_FILES)

clean:
	$(LATEXMK_CMD) -C main.tex
	rm -f $(DIST_ZIP)
