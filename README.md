# Linux BSP 前置学习（BYD 新技术院方向）

无开发板条件下，在本目录完成 **Linux 板级支持包（BSP）** 共性能力训练，便于后续对接地平线、高通、璇玑、英伟达等智驾平台的原厂 SDK/Yocto/烧录流程。

你已有的 **海思 MPP 交叉编译 + Jetson AGX 应用层** 经验，与 BSP 的衔接点见 [`docs/03-from-your-background.md`](docs/03-from-your-background.md)。

## 快速开始

```bash
cd /home/skyfend/ptz100_agx_code/linux_bsp

# 1) 检查本机工具链（aarch64 交叉编译、dtc、内核头文件等）
./scripts/check-env.sh

# 2) 可选：安装 QEMU / 常用构建依赖（需 sudo，用于模拟 ARM 启动实验）
./scripts/setup-deps.sh

# 3) 无板一条龙练习（约 10 分钟）
make practice
# 详见 docs/00-practice-without-board.md

# 4) 按顺序做实验
make lab01    # 设备树 DTS/DTC
make lab02    # 内核模块（本机验证流程）
make lab03    # 用户态 mmap 仿真寄存器（无硬件）
make lab04    # 交叉编译用户态程序（贴近 AGX/板端交付）
make lab05    # 启动链路与分区（阅读 + 小练习）
```

全部实验说明：[labs/README.md](labs/README.md)

## 目录结构

| 路径 | 说明 |
|------|------|
| `docs/` | 学习路线、厂商栈对照、面试/入职摸底知识点 |
| `notes/` | **个人笔记**（见 `notes/README.md`：concepts / labs / platform） |
| `labs/` | 可动手实验（尽量不依赖真实板子） |
| `reference/` | DTS 样例、启动术语表、脚本模板 |
| `scripts/` | 环境检查与可选依赖安装 |
| `toolchain/` | 交叉编译 Makefile 片段 |

## 建议学习顺序（约 4～8 周业余）

1. **Week 1–2**：Linux 内核基础、设备树、驱动模型 → `docs/01-roadmap.md` + lab01～lab03  
2. **Week 3**：Bootloader / 启动链 / 分区与 OTA 概念 → lab05 + `docs/02-vendor-landscape.md`  
3. **Week 4**：构建系统 Yocto 或 Buildroot 入门（文读 + 可选 clone 官方样例）  
4. **Week 5+**：按目标芯片跟原厂「Quick Start」做 **qemu 或 cheap EVB**；本仓库实验是通用打底  

## 与 ptz100 工程的关系

- 交叉编译习惯可直接复用：`ptz100` / `ptz100_agx` 的 `aarch64` 第三方库与 CMake 工程。  
- BSP 侧多出来的部分：**内核配置、DTS、驱动 bring-up、rootfs 组装、烧录与产测**，本仓库针对这部分补短板。

## 免责声明

- 各厂商 BSP 受 NDA 约束，本仓库 **不包含** 任何私有 SDK，仅提供公有技术与自学实验。  
- 上板调试仍需开发板或供应商 QEMU/仿真环境。