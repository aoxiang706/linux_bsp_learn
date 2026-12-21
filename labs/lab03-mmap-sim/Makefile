CC ?= gcc
CFLAGS := -Wall -Wextra -O2

.PHONY: all clean run

all: mmio_sim

mmio_sim: mmio_sim.c
	$(CC) $(CFLAGS) -o $@ $< -lrt

run: all
	./mmio_sim

clean:
	rm -f mmio_sim