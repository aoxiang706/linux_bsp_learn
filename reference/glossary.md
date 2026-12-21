# BSP 术语速查

| 术语 | 含义 |
|------|------|
| BSP | Board Support Package：启动 + 内核 + 驱动 + 基础 rootfs |
| DTS/DTB | 设备树源文件 / 编译二进制，描述硬件拓扑 |
| defconfig | 内核默认配置；板级增量多为 `fragment` 或 `*.cfg` |
| Yocto layer | 元数据分层；`meta-bsp`、`meta-adas` 常见 |
| recipe (.bb) | 定义如何 fetch/configure/compile/package 一个组件 |
| machine | 一台具体板或 SoC 配置集合 |
| Bring-up | 第一块板点亮：串口、存储、网口、时钟 |
| OTA A/B | 双分区无缝切换；与 bootslot 环境变量联动 |
| dma-buf | 跨驱动/用户态共享视频 buffer（相机/NPU 高频） |
| LPM / EM | 转发最长前缀匹配 / 精确匹配（NP、交换机 SDK 常见） |
| TCAM | 带掩码的硬件查表，容量有限，多与 ACL 相关 |
| reserved-memory | DTS 声明给加速器/固件的 DDR 保留区（与 NP 大表 DDR 同类问题） |