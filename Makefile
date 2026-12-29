CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5900-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5900 demo
grafico:
	./bin/ara5900 grafico assets/grafico.svg
serve:
	./bin/ara5900 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5900 demo
	./bin/ara5900 grafico /tmp/ara5900-grafico.svg
	diff assets/grafico.svg /tmp/ara5900-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5900-bin
clean:
	rm -f bin/ara5900-bin
