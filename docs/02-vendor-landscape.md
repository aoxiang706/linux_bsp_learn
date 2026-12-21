# 智驾芯片平台与 BSP 栈对照（入职摸底用）

> 厂商具体版本随项目变化，以下按 **行业常见形态** 归纳，便于建立心理地图。落地以 BYD/供应商 **NDA 文档 + release note** 为准。

## 总览

| 厂商/系列 | 典型定位 | 常见 OS/BSP 形态 | 应用层你可能已接触 |
|-----------|----------|------------------|-------------------|
| **英伟达** Drive Orin / Jetson | 高算力域控、训练与车端并存 | Ubuntu/L4T 或 DriveOS；内核+DTB 定制；CUDA/TensorRT | 你：**ptz100_agx** GStreamer/NvDeep、ROS2 |
| **地平线** Journey 5/6 等 | 国产智驾量产 | **Yocto** 定制发行版、Hobot SDK、工具链 docker | DNN/BPU 运行时、摄像头接入 |
| **高通** Snapdragon Ride / SA8xx | 座舱+智驾一体化趋势 | **Yocto/QNX**（项目而定）；Hexagon DSP；安全启动链长 | HLOS、部分 ADAS 栈闭源 |
| **璇玑等自研/合作 SoC** | 车企深度定制 | 多与供应商共建：**私有 BSP + 统一 CI**；接口常对齐 AUTOSAR/内部中间件 | 以院内部件文档为准 |

**共性**：ARM64（aarch64）为主、设备树描述硬件、rootfs 由构建系统生成、相机/以太网/CAN 驱动 bring-up 是高频工作。

## 英伟达（含 Jetson 与 Drive）

- **BSP 关键件**：Bootloader（Tegra 系）、kernel、DTB、`extlinux.conf` / partition layout  
- **差异点**：GPU/NVDEC/NVENC、**相机 ISP/GMSL**（你那套视频链路属于 BSP 之上的媒体栈，但 pin/时钟问题会落到 BSP）  
- **无板学习**：NVIDIA 文档 + 本机 **交叉编译 aarch64**；有板后用 `dmesg`、`/proc/device-tree`  

## 地平线

- **BSP 关键件**：Hobot 板级包、烧录工具（USB/以太网）、BPU 固件与驱动  
- **差异点**：**BPU** 推理与工具链绑定紧；Yocto layer 多  
- **无板学习**： públic 材料以「开发环境 docker + 模拟器有限」为主，实战通常要 EVB  

## 高通

- **BSP 关键件**：Long boot chain、**A/B slot**、固件分区多；HLOS 与 ADAS 分区可能分离  
- **差异点**：DSP/ADSP、相机 CHI/CHI-CDK、安全与权限模型  
- **无板学习**：先巩固 **分区/启动/设备树** 概念；SDK 需账号与板卡  

## 璇玑 A3（及同类车企 SoC）

公开资料少，入职后重点问清楚：

1. BSP 是 **自研团队** 还是 **ODM/芯片厂** 维护？  
2. 构建系统是 **Yocto / Buildroot / 纯脚本**？  
3. 与 **座舱、智驾、网关** 是否多 SOC 同仓库多 machine？  
4. OTA、Secure Boot、产线烧录 **谁对接**？

技术上仍按 **L2–L5**（内核/DT/Boot/构建）准备即可。

## BSP vs 你当前「应用/算法集成」边界

| 你现有强项（ptz100/ptz100_agx） | BSP 侧延伸 |
|--------------------------------|------------|
| 交叉编译、CMake、第三方 so | recipe 打包、SDK 环境脚本 `environment-setup-*` |
| 串口协议、设备 SDK | 内核 UART/GPIO/I2C 驱动、设备树节点 |
| 海思 MPP/VENC、硬编 | ISP/VI/VO pipeline、buffer 与 dma-buf |
| Jetson GStreamer | 同上 + 时钟/传感器驱动 |

本仓库刻意强化左侧尚弱的 **内核/DT/Boot/构建** 四条线。