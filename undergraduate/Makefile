# Run from the undergraduate template directory, including the standalone ZIP.
LATEXMK ?= latexmk
CLASS = sustechthesis-undergraduate.cls

.PHONY: all thesis cn en viewthesis clean cleanall
all: thesis
thesis: cn en

ifneq ($(wildcard ../sustechthesis.ins),)
$(CLASS): ../sustechthesis.ins ../sustechthesis.dtx
	$(MAKE) -C .. cls
endif

cn: $(CLASS)
	$(LATEXMK) main.tex

en: $(CLASS)
	$(LATEXMK) main_english.tex

viewthesis: thesis
	$(LATEXMK) -pv main.tex
	$(LATEXMK) -pv main_english.tex

# Limit cleanup to the two entry points and their CI output directories.
clean: CLEAN_FLAG = -c
cleanall: CLEAN_FLAG = -C
clean cleanall:
	$(LATEXMK) $(CLEAN_FLAG) main.tex main_english.tex
ifneq ($(wildcard build/release-cn),)
	$(LATEXMK) $(CLEAN_FLAG) -outdir=build/release-cn main.tex
endif
ifneq ($(wildcard build/release-en),)
	$(LATEXMK) $(CLEAN_FLAG) -outdir=build/release-en main_english.tex
endif
