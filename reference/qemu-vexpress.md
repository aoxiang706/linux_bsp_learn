# 可选扩展：QEMU vexpress-a9（安装 QEMU 后）

安装依赖：

```bash
sudo ./scripts/setup-deps.sh
```

下载上游最小镜像（需联网，体积约数十 MB 级 — 自行从 Bootlin 或 ARM 教程获取），或使用发行版自带的 `qemu-system-arm` 教程内核。

示意命令（**镜像路径需按本机实际修改**）：

```bash
qemu-system-arm -M vexpress-a9 -m 512M \
  -kernel /path/to/zImage \
  -dtb /path/to/vexpress-v2p-ca9.dtb \
  -append "console=ttyAMA0 root=/dev/mmcblk0 rootwait" \
  -nographic
```

学习目标：体验 **串口 console** 与 **kernel panic 阅读**，而非还原某一家的 Orin/J5 仿真（厂商通常不提供公开 QEMU）。