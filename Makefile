CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5048-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5048 demo
grafico:
	./bin/ara5048 grafico assets/grafico.svg
serve:
	./bin/ara5048 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5048 demo
	./bin/ara5048 grafico /tmp/ara5048-grafico.svg
	diff assets/grafico.svg /tmp/ara5048-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5048-bin
clean:
	rm -f bin/ara5048-bin
