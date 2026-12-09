.PHONY: verify verify-full paper
GP ?= gp
PDFLATEX ?= pdflatex
CXXFLAGS ?= -O3
export SOURCE_DATE_EPOCH = 1796774400
export FORCE_SOURCE_DATE = 1
export TZ = UTC

verify:
	@mkdir -p build
	$(GP) -fq -s 160M evidence/check.gp > build/verification.txt
	diff -u evidence/expected.txt build/verification.txt
	@cat build/verification.txt

verify-full: build/check-full build/seed-blocks.txt
	$(GP) -fq evidence/gen-seed-38.gp < /dev/null | cmp - evidence/seed-38.txt
	@echo 'Order-38 seed regenerated from the quartic character of F_37: MATCH'
	./build/check-full > build/full-gram.txt
	diff -u evidence/expected-full.txt build/full-gram.txt
	@cat build/full-gram.txt
	@echo 'Full Gram transcript MATCH'

build/seed-blocks.txt: evidence/seed-blocks.gp evidence/paley.gp
	@mkdir -p build
	$(GP) -fq -s 256M evidence/seed-blocks.gp > $@.tmp
	mv $@.tmp $@

build/check-full: evidence/check-full.cpp
	@mkdir -p build
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -std=c++20 -o $@ $< $(LDFLAGS) $(LDLIBS)

paper:
	@mkdir -p build
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	cp build/main.pdf paper/main.pdf
