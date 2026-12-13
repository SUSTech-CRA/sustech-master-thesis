# Makefile for SUSTechThesis

PACKAGE = sustechthesis
THESIS  = sustechthesis-example
REPORT  = sustechthesis-example-report

SOURCES = $(PACKAGE).ins $(PACKAGE).dtx
CLSFILE = dtx-style.sty $(PACKAGE).cls
ifneq ($(wildcard undergraduate/main.tex),)
CLSFILE += undergraduate/$(PACKAGE)-undergraduate.cls
endif
VERSION ?= dev-build

LATEXMK = latexmk
SHELL  := /bin/bash
WORDCOUNTLOG  = wordcount.txt

# make deletion work on Windows
ifdef SystemRoot
	RM = del /Q
else
	RM = rm -f
endif

.PHONY: all all-dev clean cleanall clean-graduate thesis viewthesis report viewreport dist dist-github undergraduate-previews doc viewdoc cls test test-pdf test-regression test-portable wordcount FORCE_MAKE

thesis: $(THESIS).pdf
report: $(REPORT).pdf

all: thesis

all-dev: doc all

cls: $(CLSFILE)

$(CLSFILE): $(SOURCES)
	xetex $(PACKAGE).ins

doc: $(PACKAGE).pdf

ifneq ($(wildcard undergraduate/Makefile),)
.PHONY: undergraduate undergraduate-cn undergraduate-en clean-undergraduate cleanall-undergraduate
undergraduate: undergraduate-cn undergraduate-en
undergraduate-cn undergraduate-en: cls
	$(MAKE) -C undergraduate $(@:undergraduate-%=%)

clean-undergraduate cleanall-undergraduate:
	$(MAKE) -C undergraduate $(@:%-undergraduate=%)

clean: clean-undergraduate
cleanall: cleanall-undergraduate
endif

# CI and releases share these PDF builds. Only graduate templates use l3build.
undergraduate-previews: cls
	mkdir -p public-test undergraduate/build/release-cn undergraduate/build/release-en
	cd undergraduate && $(LATEXMK) -outdir=build/release-cn main.tex
	cd undergraduate && $(LATEXMK) -outdir=build/release-en main_english.tex
	cp undergraduate/build/release-cn/main.pdf public-test/$(PACKAGE)-undergraduate-cn.pdf
	cp undergraduate/build/release-en/main_english.pdf public-test/$(PACKAGE)-undergraduate-en.pdf

dist-github: doc thesis test-portable test-pdf clean undergraduate-previews

dist: dist-github
	python3 test/package-release.py "$(VERSION)"

$(PACKAGE).pdf: cls FORCE_MAKE
	$(LATEXMK) $(PACKAGE).dtx

$(THESIS).pdf: cls FORCE_MAKE
	$(LATEXMK) $(THESIS)

$(REPORT).pdf: cls FORCE_MAKE
	$(LATEXMK) $(REPORT)

viewdoc: doc
	$(LATEXMK) -pv $(PACKAGE).dtx

viewthesis: thesis
	$(LATEXMK) -pv $(THESIS)

viewreport: report
	$(LATEXMK) -pv $(REPORT)

test: test-regression test-pdf

test-regression:
	l3build check

# Full page traces depend on the TeX distribution and package versions.
test-portable:
	l3build check thesis english reports layout

test-pdf: cls FORCE_MAKE
	bash test/test.sh

clean: clean-graduate

clean-graduate:
	l3build clean
	$(LATEXMK) -c $(PACKAGE).dtx $(THESIS) $(REPORT)
	-@$(RM) -rf *.aux *.bbl *.blg
	-@$(RM) -rf _minted-*
	-@$(RM) -rf *~ *_markdown_* *.markdown.*

cleanall: clean-graduate
	-@$(RM) $(CLSFILE)
	-@$(RM) -rf public-test dist
	-@$(RM) $(PACKAGE).pdf $(THESIS).pdf $(REPORT).pdf

wordcount : $(THESIS).tex
	@echo '************  Word count ************' | tee -a $(WORDCOUNTLOG)
	@date +"%Y-%m-%d %H:%M:%S" | tee -a $(WORDCOUNTLOG)
	@if grep -v ^% $< | grep -q '\\documentclass\[[^\[]*english'; then \
		texcount $< -inc -char-only | awk '/total/ {getline; print "英文字符数\t\t\t:",$$4}' | tee -a $(WORDCOUNTLOG); \
	else \
		texcount $< -inc -ch-only   | awk '/total/ {getline; print "纯中文字数\t\t\t:",$$4}' | tee -a $(WORDCOUNTLOG); \
	fi
	@texcount $< -inc -chinese | awk '/total/ {getline; print "总字数（英文单词 + 中文字）\t:",$$4}' | tee -a $(WORDCOUNTLOG)