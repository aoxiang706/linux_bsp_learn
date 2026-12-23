# Jetson AGX Orin：extlinux、FDT、bootargs、bus@0

> 设备：`ssh skyfend@192.168.2.132`（skyfend-desktop）  
> 更新：2026-12-23  
> 关联：lab05 启动链；[soc-som-carrier.md](soc-som-carrier.md)

## 1. extlinux 与 FDT

```text
LABEL primary
      LINUX /boot/Image
      INITRD /boot/initrd
      APPEND ${cbootargs} root=/dev/mmcblk0p1 rw rootwait ...
      FDT /boot/dtb/kernel_tegra234-p3737-0000+p3701-0005-mdn701v12.dtb
      OVERLAYS /boot/ptz100-gnss-pps-gpio.dtbo
```

| 字段 | 含义 |
|------|------|
| **LINUX** | 内核镜像 `Image` |
| **INITRD** | 初始 ramdisk |
| **APPEND** | 内核命令行（与 `chosen/bootargs` 同源或一致） |
| **FDT** | **Flattened Device Tree**，要加载的 **`.dtb` 路径** |
| **OVERLAYS** | **DTBO** 插件（Spotter GNSS PPS GPIO） |

### DTB 文件名

`kernel_tegra234-p3737-0000+p3701-0005-mdn701v12.dtb`

| 片段 | 含义 |
|------|------|
| `tegra234` | SoC Orin |
| `p3737-0000+p3701-0005` | 载板 + 模组参考设计 |
| `mdn701v12` | 产品/板级变体后缀（Spotter BSP 命名） |

## 2. chosen/bootargs（Spotter AGX 实测）

| 参数 | 含义 |
|------|------|
| `root=/dev/mmcblk0p1` | 根在 eMMC 分区 1 |
| `rw` / `rootwait` / `rootfstype=ext4` | 可写、等设备、ext4 |
| `console=ttyTCU0,115200` | 串口控制台 |
| `console=tty0` | 帧缓冲控制台 |
| `net.ifnames=0` | 网卡 eth0 传统命名 |
| `firmware_class.path=/etc/firmware` | 固件路径 |
| `bl_prof_dataptr=...` | NVIDIA bootloader profile 指针 |

## 3. bus@0 节选（`ls /proc/device-tree/bus@0/ | head -30`）

| 节点 | 含义 |
|------|------|
| `ethernet@2310000` 等 | 以太网 MAC |
| `gpio@2200000` | GPIO（PPS overlay 等） |
| `gpu@17000000` | GPU |
| `host1x@13e00000` | 相机/显示管线 |

≈ lab01 的 `soc { }` 子树，规模更大。

## 4. 三条路径

```text
extlinux FDT + OVERLAYS  →  内核加载
/proc/device-tree/      →  运行时查看
labs/virt-adc-sensor.dts →  教学用，与真机文件无 1:1 对应
```