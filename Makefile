CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3964-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3964 demo
grafico:
	./bin/ara3964 grafico assets/grafico.svg
serve:
	./bin/ara3964 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3964 demo
	./bin/ara3964 grafico /tmp/ara3964-grafico.svg
	diff assets/grafico.svg /tmp/ara3964-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3964-bin
clean:
	rm -f bin/ara3964-bin
