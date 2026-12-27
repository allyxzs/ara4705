CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4705-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4705 demo
grafico:
	./bin/ara4705 grafico assets/grafico.svg
serve:
	./bin/ara4705 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4705 demo
	./bin/ara4705 grafico /tmp/ara4705-grafico.svg
	diff assets/grafico.svg /tmp/ara4705-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4705-bin
clean:
	rm -f bin/ara4705-bin
