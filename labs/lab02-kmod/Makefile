obj-m += hello_bsp.o

KDIR ?= /lib/modules/$(shell uname -r)/build
PWD  := $(shell pwd)

KCC ?= $(shell command -v gcc-12 >/dev/null && echo gcc-12 || echo gcc)

.PHONY: all clean install-module remove-module test check-compiler

check-compiler:
	@if ! command -v gcc-12 >/dev/null; then \
	  echo "WARN: gcc-12 not found; Ubuntu 6.8 headers usually need: sudo apt install gcc-12"; \
	fi

all: check-compiler
	$(MAKE) -C $(KDIR) M=$(PWD) CC=$(KCC) modules

clean:
	$(MAKE) -C $(KDIR) M=$(PWD) clean

install-module: all
	sudo insmod hello_bsp.ko
	dmesg | tail -5

remove-module:
	sudo rmmod hello_bsp 2>/dev/null || true

test: all
	@echo "Load manually (needs sudo):"
	@echo "  sudo insmod hello_bsp.ko"
	@echo "  dmesg | tail"
	@echo "  sudo rmmod hello_bsp"