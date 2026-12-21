# Top-level convenience targets for labs

LABS := lab01-dts lab02-kmod lab03-mmap-sim lab04-cross-hello lab05-boot-quiz

.PHONY: all check practice lab01 lab02 lab03 lab04 lab05 help

all: help

help:
	@echo "Targets: check practice lab01 lab02 lab03 lab04 lab05"
	@echo "  check — run scripts/check-env.sh"
	@echo "  lab0N — build/run lab under labs/"

check:
	@./scripts/check-env.sh

practice: lab01 lab03 lab04
	$(MAKE) -C labs/lab01-dts check
	$(MAKE) -C labs/lab03-mmap-sim run
	$(MAKE) -C labs/lab04-cross-hello inspect
	@echo "practice OK (lab02 needs gcc-12; lab05 is reading)"

lab01:
	$(MAKE) -C labs/lab01-dts all

lab02:
	$(MAKE) -C labs/lab02-kmod all

lab03:
	$(MAKE) -C labs/lab03-mmap-sim all

lab04:
	$(MAKE) -C labs/lab04-cross-hello all

lab05:
	@echo "Lab05 is documentation + quiz — open labs/lab05-boot-chain/README.md"