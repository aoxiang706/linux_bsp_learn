# Linux BSP 学习路线图（智驾 SoC 通用）

## BSP 工程师在做什么

在芯片原厂参考设计之上，为 **具体车型/域控板卡** 交付可量产软件底座：

```text
BootROM → BLx/ATF（部分平台）→ U-Boot/UEFI → Linux Kernel (+ DTB)
    → rootfs（Yocto/Buildroot/厂商镜像）→ 驱动与固件 → 上层 AD 栈
```

常见职责：

- **Bring-up**：串口先通、存储/DDR/电源时序、时钟与 pinmux（设备树）
- **内核**：defconfig 增量、`drivers/` 平台驱动、调试 stall/panic
- **根文件系统**：打包、启动脚本、read-only、A/B 或 OTA 分区
- **性能与确定性**：CPU/GPU/NPU 绑核、带宽、相机 CSI/ISP pipeline
- **产线与合规**：烧录、鉴权、Secure Boot（依项目）

## 知识分层（建议掌握深度）

| 层级 | 内容 | 无板可练到什么程度 |
|------|------|-------------------|
| L0 | C、Makefile、Git、调试习惯 | 本仓库 lab04 |
| L1 | Linux 用户态：进程、线程、epoll、mmap、udev | lab03 |
| L2 | 内核：模块、字符设备、platform/bus、DMA 概念 | lab02 + 书 |
| L3 | 设备树：DTS/DTC、overlay、pinctrl/gpio/clock | lab01 |
| L4 | Boot：U-Boot、FIT image、内核 cmdline、分区 | lab05 |
| L5 | 构建系统：Yocto/BitBake 或 Buildroot | 文档 + 官方 docker |
| L6 | SoC 专属：NPU/Camera/CAN/TSN、厂商媒体栈 | 需 SDK 或 EVB |

## 推荐书目 / 资料（公有）

1. **Linux 设备驱动开发**（宋宝华 或 Corbet《LDD3》思路）— 驱动模型  
2. **Bootlin 培训笔记**（free）：内核/DTS/Buildroot 入门质量高  
3. **Yocto Project Documentation** — 车载项目常用  
4. 内核文档：`Documentation/devicetree/`（随主线内核）

## 与四大类智驾平台的对应关系

详见 [`02-vendor-landscape.md`](02-vendor-landscape.md)。共性优先学 **ARM64 + DTS + Yocto**；差异在 **Boot 链条、图形/NPU 栈、相机 pipeline**。

## 每周自检（入门达标）

- [ ] 能读一段 DTS，说出某外设的 `compatible`、`reg`、`interrupts` 含义  
- [ ] 能写一个 **platform 驱动骨架**（或与设备树匹配的模块思路）  
- [ ] 能解释 `Image` / `dtb` / `rootfs` 如何被 Bootloader 加载  
- [ ] 能用 `aarch64-linux-gnu-gcc` 编出可在板端运行的静态或动态链接小程序  
- [ ] 知道 Yocto 里 **machine**、**layer**、**recipe**、**image** 各指什么  

完成本仓库 lab01–lab05 即覆盖前五项的「桌面演练版」。