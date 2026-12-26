LATEXMK := latexmk
MAIN := main.tex

BUILD_DIR := build
DIST_DIR := dist

VERSION := $(shell git describe --tags --always --dirty 2>/dev/null || echo dev)
PDF_NAME := manual-book-galonku-$(VERSION).pdf
PDF := $(DIST_DIR)/$(PDF_NAME)

.PHONY: all build clean distclean view version help

all: build

build:
	@command -v $(LATEXMK) >/dev/null 2>&1 || { \
		echo "Error: latexmk belum terinstall."; \
		exit 1; \
	}
	@mkdir -p $(BUILD_DIR) $(DIST_DIR)
	$(LATEXMK) -pdf \
		-interaction=nonstopmode \
		-halt-on-error \
		-file-line-error \
		-outdir=$(BUILD_DIR) \
		$(MAIN)
	@cp $(BUILD_DIR)/main.pdf $(PDF)
	@echo ""
	@echo "Build berhasil: $(PDF)"

version:
	@echo "$(VERSION)"

view: build
	@xdg-open "$(PDF)" >/dev/null 2>&1 &

clean:
	$(LATEXMK) -C -outdir=$(BUILD_DIR) $(MAIN)

distclean: clean
	rm -rf $(DIST_DIR)

help:
	@echo "GalonKu Manual Build"
	@echo ""
	@echo "make build       Build PDF"
	@echo "make view        Build dan buka PDF"
	@echo "make version     Tampilkan versi Git"
	@echo "make clean       Hapus file sementara LaTeX"
	@echo "make distclean   Hapus file sementara dan hasil build"
	@echo "make help        Tampilkan bantuan"
