#include <stdio.h>
#include <unistd.h>

int main(void)
{
	printf("linux_bsp lab04: hello from TARGET=%s\n",
#ifdef BSP_LAB_ARM64
	       "aarch64"
#else
	       "native"
#endif
	);
	return 0;
}