SRC     := rapport.md $(wildcard chapitres/*.md)
DEPS    := $(SRC) metadata.yaml references.bib defaults/commun.yaml \
           $(wildcard filters/*.lua) $(wildcard templates/*)
PANDOC  := pandoc -d defaults/commun.yaml

all: dist/rapport.pdf dist/rapport.html dist/rapport.docx

dist/rapport.pdf: $(DEPS) defaults/pdf.yaml | dist
	$(PANDOC) -d defaults/pdf.yaml rapport.md -o $@

dist/rapport.html: $(DEPS) defaults/html.yaml styles/rapport.css | dist
	$(PANDOC) -d defaults/html.yaml rapport.md -o $@

dist/rapport.docx: $(DEPS) defaults/docx.yaml reference.docx | dist
	$(PANDOC) -d defaults/docx.yaml rapport.md -o $@

dist:
	mkdir -p $@

clean:
	rm -rf dist

.PHONY: all clean
