// SPDX-License-Identifier: GPL-2.0
/* Lab: minimal kernel module — same workflow as platform driver bring-up */

#include <linux/init.h>
#include <linux/kernel.h>
#include <linux/module.h>

static int __init hello_bsp_init(void)
{
	pr_info("linux_bsp lab02: module loaded (build=%s)\n", THIS_MODULE->name);
	return 0;
}

static void __exit hello_bsp_exit(void)
{
	pr_info("linux_bsp lab02: module removed\n");
}

module_init(hello_bsp_init);
module_exit(hello_bsp_exit);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("bsp-lab");
MODULE_DESCRIPTION("BYD BSP pre-study hello module");