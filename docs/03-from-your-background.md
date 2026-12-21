# 从现有经历到 Linux BSP（含华为 NP + 当前双仓）

> 对照人：袁伟健（A25314）  
> 当前主线：`cur/ptz100_agx`（Spotter AGX 下位机）、`cur/host_computer`（SSF200 产测上位机）  
> 历史：**华为 NP 芯片 SDK — 算法集成与控制面**（交换机/路由器场景）、ptz100 海思嵌入式

## 结论先说

**是的，已经具备很好的基础** —— 但不是「已经会 BSP」，而是 **比纯应用开发更接近 BSP 的「系统交付 + 硬件抽象 + 产线闭环」组合**。  
入职 BSP 团队时，你的 **切口** 应放在：**把 AGX 下位机里你已碰过的系统边界（启动、时间、视频、以太网、配置分区）往内核/镜像/设备树再下沉一层**；用 **host_computer** 理解 **出厂镜像里 BSP 必须保证什么**，用 **NP 控制面经历** 理解 **在芯片 SDK 上做算法/特性集成、与底层能力表对齐** 的交付方式。

---

## 三条经历如何叠成 BSP 能力栈

```text
华为 NP（控制面 / SDK / 算法集成 — 交换机路由器）
    → 特性下发、表项/策略编排、SDK API、与软硬能力边界
ptz100_agx（域控整机软件 / ROS2 / 设备 / 上云）
    → 真实 Linux 板端行为、联调、运维、协议与整机
host_computer（产测 / 0x77 真机载荷 / 装配与限值）
    → 「板子出厂时长什么样」、协议与 SN/树状结构
         ↓
Linux BSP（镜像 + 内核/DTS + 驱动 + rootfs + 烧录）
    → 让上面两层依赖的假设全部成立
```

---

## 1. 华为 NP SDK — LPM/EM 算法集成 + 转发资源编程（交换机/路由器）

### 1.1 你在 SDK 里实际动的是什么（术语对齐）

行业里（含 [Marvell DAO Flow](https://marvellembeddedprocessors.github.io/dao/guides/dao-devel/prog_guide/flow.html)、[AMD DDR BCAM (EM)](https://docs.amd.com/r/2026.1-English/ug1308-vitis-p4-user-guide/HBM/DDR-BCAM-EM)、[DRAM TCAM LPM 模式](https://docs.amd.com/r/2.0-English/pg468-dstcam/Features) 等公开文档）常见划分是：

| 概念 | 典型用途 | 常见存放 |
|------|----------|----------|
| **LPM**（Longest Prefix Match） | IPv4/IPv6 **最长前缀路由**、VPN 表项 | TCAM 和/或 **DDR/HBM** 上的 LPM 结构 |
| **EM**（Exact Match） | **精确匹配**（MAC、五元组、策略键等） | 片上 SRAM、**DDR 大表**、或硬件 BCAM |
| **TCAM** | 三元/掩码匹配、ACL、小中规模快线表 | **片上 TCAM**，容量贵、功耗高 |
| **DDR** | 大规模表项、算法数据结构 | 片外内存，经 **DMA/总线** 由 NP 引擎访问 |

你补充的工作要点是：**算法侧主要做 LPM 和 EM 集成**，并且会 **控制 NP 上与 LPM/EM 转发相关的寄存器**，以及对 **TCAM、DDR 表内存做读写配置**——这已经落在 **「转发引擎资源层」**，而不只是上层网管协议；和 Linux BSP 里的 **MMIO、保留内存、加速器初始化** 是一条技术谱系上的相邻段。

```text
Linux 控制面进程
    → 厂商 NP SDK（LPM/EM 算法与表项生命周期）
        → 写转发相关寄存器 + 填 TCAM / DDR 表
            → NP 快线按表项转发（包面无需 CPU 逐包处理）
```

### 1.2 与车载 Linux BSP 的关联（比「泛泛控制面」更贴）

| NP（LPM/EM + TCAM/DDR + 寄存器） | 车载 BSP / 域控 |
|----------------------------------|-----------------|
| 表项 **insert/update/delete** 与一致性 | NPU **模型/权重加载**、固件 blob、**reserved-memory** 分区 |
| 访问 **TCAM/DDR** 的 SDK 路径 | **dma-buf / CMA / carveout**；DTS 里 `reserved-memory` 给加速器的保留区 |
| 配置 **转发引擎寄存器** | 平台驱动里 **ioremap + readl/writel**、clock/reset  asserted 顺序（见本仓库 lab03） |
| TCAM 容量满 → 迁 EM/DDR 或降级（业界常见） | 相机/推理 **带宽与内存池** 不够时的 fallback，同样需要 **资源边界** 思维 |
| SDK 与 **微码/硬件版本** 强绑定 | **内核模块 + 固件版本 + DTB** 三元组匹配（OTA 回归要点） |

**对你转 BSP 的特别意义**：你不是只写过「配置界面」，而是碰过 **专用内存与引擎寄存器**——这比纯 ROS 应用更接近 BSP 同事的日常工作之一（**把硬件资源在软件里管对**）。短板主要是：当时路径在 **NP SDK 封装内**，而不是 Linux **platform driver / DTS** 一手写；补齐即可衔接。

### 1.3 和「纯 BSP 驱动」的分工与切口

| 你（NP SDK LPM/EM） | BSP 同事 | 协作面 |
|---------------------|----------|--------|
| 表项算法、资源规划、SDK API | 第一次点亮、驱动 probe、内存映射 | **DDR 保留区大小、寄存器基址** 是否在 DTS/手册里一致 |
| 寄存器/TCAM/DDR 读写（经 SDK） | `/dev/*`、内核侧 mmap、中断 | **用户态能否下发、是否需要内核代理** |
| 交换机整机回归 | 镜像、分区、产测 | **表项/配置与出厂镜像版本** 一并回归 |

**推荐切口（面试可直说）**：  
「做过 **NP LPM/EM 算法集成**，包括 **转发寄存器、TCAM 与 DDR 表项** 的配置路径；希望在车载域控把同样能力接到 **Linux 保留内存、加速器驱动与 BSP 镜像** 上，并结合 AGX/产测做 **出厂可测**。」

### 1.4 和本仓库实验的对应

| 实验 | 与 LPM/EM 工作的联想 |
|------|----------------------|
| lab03 MMIO 仿真 | 同一类思维：**寄存器窗口** 上的 CONTROL/DATA，只是车载可能在驱动里 |
| lab01 DTS | `reserved-memory`、`reg = <基址 大小>` 描述 **DDR 给 NP/BPU 的窗口** |
| lab05 分区 | 大表/固件常放 **独立分区或与 rootfs 隔离的 persist** |

更细的转发术语表：[reference/np-lpm-em-primer.md](../reference/np-lpm-em-primer.md)

---

## 2. `ptz100_agx` — 最强的「离 BSP 只有一层纸」的关联

你已经在板端 Linux **用户态/中间层** 做了大量 BSP **下游消费者** 的工作，关联点非常具体：

| 你在 agx 的工作 | BSP 关联点（可主动往上学） |
|-----------------|----------------------------|
| `iotDevices`（和普等）SDK、重连、配置 yaml | I2C/UART/GPIO 在 DTS 里的节点；**probe 失败 = SDK 永远连不上** |
| `gstNvDeeps`、双路 RTSP、低延迟 | **CSI/MIPI、ISP、drm/nvhost、dma-buf**；你懂 buffer，BSP 懂 **传感器时钟与 lanes** |
| Alink / `eth_link` / 0x73、0xEC 等 | **MAC/PHY、链路与接口管理**；与 NP **控制面管网口/表项** 同类，只是车载走私有协议栈 |
| `sysmonit`、进程/ROS/Bag/chrony | **systemd 启动序、cgroup、PPS `/dev/pps0`、内核 timekeeping**（你们有时间同步设计文档） |
| Docker / OTA / 出厂部署 | **rootfs、分区、A/B、镜像版本与 kernel 匹配** |
| `aarch64` 第三方 so、CMake | 与 BSP **SDK 环境脚本 / sysroot** 一致；Yocto 只是把路径自动化 |

**切入点（入职后最快产出）**：  
选你已 **踩过坑** 的一条链做深，例如：

1. **相机/视频**：从 GStreamer 一路往下追到 **传感器 DTS + 驱动模块是否加载**；  
2. **时间同步**：从 chrony/PPS 设计往下读 **PPS 设备树与 gpio**；  
3. **以太网/子设备**：从 Alink 异常往下查 **PHY、链路、防火墙前的 interface 命名（udev）**。

面试时可以说：**「我在 AGX 上维护整机软件，常态是和 BSP 假设对齐；转岗希望从已负责的视频/时间/以太网三条线参与 bring-up。」**

---

## 3. `host_computer` — 产线视角：BSP 的「验收标准」

上位机不编内核，但定义了 **板端必须暴露什么** —— 这是 BSP 与产线交接面：

| host_computer 侧 | BSP 必须保证 |
|------------------|--------------|
| 真机 `agx_0x77_*.hex`、与下位机协议一致 | **固件版本、MAC/SN、子设备枚举** 在镜像/分区里可读、可写 |
| `config/profiles/SSF200` 限值、工站、装配树 | **校准区 / persist 分区**、出厂默认配置、只读根文件系统等 |
| 整机/来料/装配测试流 | **烧录工具、进入测试模式的主控命令、串口/网口产测服务** 是否在 rootfs 里 |
| 与 agx **同一套 0x77 语义** | BSP 变更 **不能** 静默改二进制布局；你两边都懂，适合当 **BSP ↔ 产测** 接口人 |

**切入点**：  
「我做过 SSF200 产测与 AGX 真机协议对齐，熟悉 **出厂态长什么样**；做 BSP 时会优先保证 **分区、SN、子设备上报、可测性** 与产线一致。」—— 车企极看重这条。

---

## 4. 仍建议补的短板（与本仓库实验对应）

| 缺口 | 原因 | 本仓库 |
|------|------|--------|
| 设备树与 pinmux | agx 多在 yaml/SDK 层，少改 DTS | lab01 |
| 内核模块/驱动模型 | LPM/EM 多在 SDK 内封装，不等同于 Linux `platform_driver` | lab02 |
| MMIO/中断直觉 | 已写 NP **转发寄存器**，需映射到内核 `ioremap`/DTS `reg` | lab03 |
| 启动链与分区 | OTA 用过，未必拆过 boot 各段 | lab05 |
| Yocto/镜像组装 | 当前是 Docker/交付包，不是 bitbake | `docs/04-build-systems-primer.md` |

---

## 5. 推荐的三条「叙事线」（简历 + 入职谈话）

1. **系统型**：海思/ptz100 → AGX 整机 → 产测闭环；从 **端—边—产线** 理解镜像与协议。  
2. **转发资源型**：华为 NP **LPM/EM + TCAM/DDR 表与寄存器** → AGX 以太网/设备管理 → 域控 **保留内存 + 加速器驱动 + Linux 配置面** 交界。  
3. **接口人型**：`ptz100_agx` 与 `host_computer` **0x77/子设备同源**，适合 **BSP 出厂态与产测** 联调。

**简历可写一句（BSP 方向）**：  
在 NP SDK **LPM/EM 算法集成**（转发寄存器、TCAM/DDR 表配置，交换机/路由器）与 Spotter AGX 整机交付、SSF200 产测协议对齐经验基础上，补齐 Linux **设备树/启动链/内核模块** 训练，目标参与智驾域控 **bring-up、rootfs 与产线可测性**。

---

## 6. 与 `linux_bsp` 实验怎么配合当前工作

| 实验 | 和当前项目的联想 |
|------|------------------|
| lab01 DTS | 对照 agx 串口/网口/相机，在 DTS 里找「若我来描述这块板」会写哪些节点 |
| lab03 MMIO | 联想 SDK 下发前驱动对硬件的寄存器访问 —— 控制面调 ioctl，内核里常是 `readl/writel` |
| lab04 交叉编译 | 与 agx 现有 `aarch64-linux-gnu-gcc` 同一习惯 |
| lab05 启动/分区 | 对照 OTA、出厂镜像、host_computer 需要的 **persist/出厂参数** |

有板之后：**用你 host_computer 的一轮产测当 BSP 回归** —— 这比单纯跑 hello world 更贴近 BYD 域控交付。