# Lab01 — 设备树练习

> 类型：实验笔记  
> 更新：2026-12-23  
> 关联：`labs/lab01-dts/`、[concepts/dtc-dts-dtb.md](../concepts/dtc-dts-dtb.md)

## 已完成

- [x] 阅读 `virt-adc-sensor.dts` 结构（/ → cpus/memory/soc）
- [x] 容器内 `make -C labs/lab01-dts all decompile check`
- [x] diff 源码 vs `virt-adc-sensor.decompiled.dts`
- [x] 阅读 `broken-example.dts`
- [x] UART `clock-frequency` 24M → 48M（反编译 `0x2dc6c00`）
- [x] `can0` `status = "disabled"`（DTB 1213 → 1217 bytes）
- [x] AGX `model` / `compatible` / `bus@0` / `bootargs`

## 练习记录

| 改动 | 源码 | 反编译验证 |
|------|------|------------|
| UART 时钟 | `<48000000>` | `<0x2dc6c00>` |
| CAN 关闭 | `status = "disabled"` | `can@13000000` 下 `disabled` |

## AGX 对照摘要

| lab01 | AGX |
|-------|-----|
| `soc { }` | `bus@0/` |
| `chosen`（概念） | `/proc/device-tree/chosen/bootargs` |

**平台细节（勿写进本文件，见专文）：**

- 硬件套娃：[../platform/jetson-agx-orin/soc-som-carrier.md](../platform/jetson-agx-orin/soc-som-carrier.md)
- 启动 FDT：[../platform/jetson-agx-orin/boot-extlinux-fdt.md](../platform/jetson-agx-orin/boot-extlinux-fdt.md)

## 一句话

DTS 是「原理图 + 地址表」；只维护 `.dts`；真机看 `/proc/device-tree/` 与 extlinux 的 FDT。