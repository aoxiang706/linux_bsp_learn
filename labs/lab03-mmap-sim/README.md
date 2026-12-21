# Lab03 — MMIO 仿真

内核里典型写法：`ioremap()` + `readl/writel` + 中断里更新 `STATUS`。

本程序用 **共享内存** 模拟寄存器窗口，无需硬件。

```bash
make run
```

思考题：为何量产车端不鼓励应用直接 `mmap /dev/mem`？（安全、虚拟化、权限）