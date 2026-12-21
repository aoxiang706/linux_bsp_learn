/*
 * Userspace MMIO simulator — teaches what kernel drivers hide behind mmap/read/write.
 * Run without root. Real BSP: same offsets live in physical memory; use a driver + dma.
 */
#define _GNU_SOURCE
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

#define SHM_NAME "/linux_bsp_mmio_sim"
#define MAP_SIZE 4096u

enum reg_offset {
	REG_ID      = 0x00,
	REG_STATUS  = 0x04,
	REG_CONTROL = 0x08,
	REG_DATA    = 0x0c,
};

static volatile uint32_t *regs;

static void device_reset(void)
{
	regs[REG_ID / 4]      = 0x42535001u; /* 'BSP' + 1 */
	regs[REG_STATUS / 4]  = 0x1;         /* ready */
	regs[REG_CONTROL / 4] = 0x0;
	regs[REG_DATA / 4]    = 0x0;
}

static uint32_t mmio_read(enum reg_offset off)
{
	return regs[off / 4];
}

static void mmio_write(enum reg_offset off, uint32_t val)
{
	regs[off / 4] = val;
	/* side effect: write DATA clears STATUS busy bit */
	if (off == REG_DATA)
		regs[REG_STATUS / 4] &= ~0x2u;
}

int main(void)
{
	int fd = shm_open(SHM_NAME, O_CREAT | O_RDWR, 0600);
	if (fd < 0) {
		perror("shm_open");
		return 1;
	}
	if (ftruncate(fd, MAP_SIZE) != 0) {
		perror("ftruncate");
		return 1;
	}
	void *map = mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	if (map == MAP_FAILED) {
		perror("mmap");
		return 1;
	}
	regs = (volatile uint32_t *)map;
	device_reset();

	printf("MMIO ID=0x%08x STATUS=0x%08x\n",
	       mmio_read(REG_ID), mmio_read(REG_STATUS));

	mmio_write(REG_CONTROL, 0x1); /* start conversion (fake) */
	regs[REG_STATUS / 4] |= 0x2u;   /* busy */
	mmio_write(REG_DATA, 0xdeadbeef);

	printf("After fake ADC: STATUS=0x%08x DATA=0x%08x\n",
	       mmio_read(REG_STATUS), mmio_read(REG_DATA));

	printf("lab03 OK — compare with char device + ioremap in kernel\n");

	munmap(map, MAP_SIZE);
	close(fd);
	shm_unlink(SHM_NAME);
	return 0;
}