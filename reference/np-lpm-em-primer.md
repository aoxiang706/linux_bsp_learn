# NP 转发资源速成（LPM / EM / TCAM / DDR）

面向已从华为 NP SDK 转入车载 BSP 学习的对照笔记；公开资料可与各家 NP/P4 SDK 类比，**不等同于华为内部实现细节**。

## 概念

- **LPM（Longest Prefix Match）**  
  路由类最长前缀匹配（IPv4/IPv6/VPN）。硬件/SDK 常提供 **前缀长度 + 压缩** 以节省表项。  
  参考：AMD DRAM Semi-Ternary CAM 的 [LPM 模式说明](https://docs.amd.com/r/2.0-English/pg468-dstcam/Features)（百万级表项、DRAM 后端）。

- **EM（Exact Match）**  
  键完全相等才命中（MAC、精确流表项等）。大规模 EM 常放 **DDR/HBM**。  
  参考：[HBM/DDR BCAM (EM)](https://docs.amd.com/r/2026.1-English/ug1308-vitis-p4-user-guide/HBM/DDR-BCAM-EM)（键宽、容量 8K～数千万级）。

- **TCAM**  
  Ternary CAM：带掩码的并行查找，适合 ACL/规则，但 **面积与功耗** 限制容量。  
  业界常见：**规则优先 TCAM，溢出或大规模路由走 DDR LPM/EM**（参见 [Marvell Flow/TCAM 容量讨论](https://marvellembeddedprocessors.github.io/dao/guides/dao-devel/prog_guide/flow.html)）。

- **DDR（表项内存）**  
  片外 DRAM 存大规模转发表或算法结构；CPU/SDK 通过 **总线/DMA** 写入，转发引擎异步读。  
  车载类比：NPU **权重与中间 buffer**、相机 **frame buffer pool** 的 carveout。

## 你在 SDK 里典型动作（抽象）

1. 按产品规格选择 **LPM 或 EM** 表类型与容量；  
2. 通过 SDK 写 **引擎寄存器**（使能、bank、哈希、老化等——以厂商手册为准）；  
3. **读写 TCAM 行** 或 **DDR 表块**（建表、更新、删除）；  
4. 与控制面协议/路由进程联调，确认 **命中/缺失、统计、异常**。

## 映射到 Linux BSP 关键词

| NP 侧 | Linux/BSP 侧 |
|-------|----------------|
| DDR 表基址与大小 | `reserved-memory`、`dma-ranges`、CMA 大小 |
| 引擎寄存器物理地址 | DTS `reg`，驱动 `devm_ioremap_resource` |
| TCAM 资源分配 | 无直接 TCAM；类似 **片上 SRAM/OCM** 或加速器内部 memory |
| SDK 版本 ↔ 微码 | **内核 driver 版本 ↔ 固件 ↔ DTB** |
| 表项下发 | `ioctl`、netlink、或厂商 char 设备（车载 NPU 同理） |

## 延伸阅读（公有）

- NXP QorIQ：**USDPAA LPM IPv4 forwarding**（[SDK 文档索引](https://docs.nxp.com/bundle/GUID-39A0A446-70E5-4ED7-A580-E7508B61A5F1/page/GUID-621ECB58-DF77-41B1-98F5-A7C185EC2BBC.html)）— 另一条「LPM + SDK」产品线。  
- AMD Pensando SSDK：**LPM 路由 offload 到 DDR**（[Ready-to-Deploy Libraries](https://docs.amd.com/r/en-US/ug1668-amd-pensando-ssdk-sdn-policy-offload-user-guide/Ready-to-Deploy-Libraries)）。