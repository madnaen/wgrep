WANGC  ?= wangc
PREFIX ?= $(HOME)/.local/bin

.PHONY: all build install clean

all: build

build:
	$(WANGC) build --strip src/wgrep.wg -o wgrep

install: build
	mkdir -p $(PREFIX)
	cp wgrep $(PREFIX)/wgrep

clean:
	rm -f wgrep
