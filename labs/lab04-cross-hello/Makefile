include ../../toolchain/cross.mk

NATIVE_CC ?= gcc

.PHONY: all clean inspect native

all: hello_aarch64

native: hello_native

hello_native: main.c
	$(NATIVE_CC) $(TARGET_CFLAGS) -o $@ main.c

hello_aarch64: main.c
	$(CC) $(TARGET_CFLAGS) -DBSP_LAB_ARM64 -o $@ main.c

inspect: hello_aarch64
	file hello_aarch64
	readelf -h hello_aarch64

clean:
	rm -f hello_aarch64 hello_native