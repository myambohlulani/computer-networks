PANDOC		:= pandoc
CHAPTERS	:= $(sort $(wildcard chapters/*.md))
METADATA	:= metadata.yml
OUTPUT		:= build
PDF			:= $(OUTPUT)/Computer\ Networks.pdf
HTML		:= $(OUTPUT)/index.html
COMMON		:= --metadata-file=$(METADATA) \
			   --toc \
			   --number-sections \
			   --syntax-highlighting=breezedark \
			   -f markdown+rebase_relative_paths

.PHONY: all pdf html clean

all: pdf html

$(OUTPUT):
	@mkdir -p $@

pdf: $(OUTPUT)
	@$(PANDOC) $(CHAPTERS) $(COMMON) \
	-s --pdf-engine=xelatex --include-in-header=styles/header.tex \
	--resource-path=.:images -o $(PDF)

html: $(OUTPUT)
	@$(PANDOC) $(CHAPTERS) $(COMMON) --css=styles/book.css \
    --resource-path=.:images \
	-s -o $(HTML)

clean:
	@rm -rf $(OUTPUT)