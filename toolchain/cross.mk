# Shared cross-compile settings (align with ptz100-style aarch64-gnu toolchain)

CROSS_COMPILE ?= aarch64-linux-gnu-
CC            := $(CROSS_COMPILE)gcc
CXX           := $(CROSS_COMPILE)g++
AR            := $(CROSS_COMPILE)ar
STRIP         := $(CROSS_COMPILE)strip

ARCH          ?= arm64
TARGET_CFLAGS ?= -O2 -Wall -Wextra