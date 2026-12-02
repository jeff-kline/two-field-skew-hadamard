.PHONY: verify verify-full paper
GP ?= gp
PDFLATEX ?= pdflatex
CXXFLAGS ?= -O3
export SOURCE_DATE_EPOCH = 1796083200
export FORCE_SOURCE_DATE = 1
export TZ = UTC

verify:
	@mkdir -p build
	$(GP) -fq -s 160M evidence/check.gp > build/verification.txt
	diff -u evidence/expected.txt build/verification.txt
	@cat build/verification.txt

verify-full: build/check-full
	./build/check-full

build/check-full: evidence/check-full.cpp
	@mkdir -p build
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -std=c++20 -o $@ $< $(LDFLAGS) $(LDLIBS)

paper:
	@mkdir -p build
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	cp build/main.pdf paper/main.pdf
