# Yocto / Buildroot 入门（无板阶段）

车载 BSP **多半**在 Yocto 上叠 layer；部分项目用 Buildroot 做轻量 rootfs。

## 先建立词汇

- **Buildroot**：Makefile 驱动的 rootfs 生成器，学习曲线较平缓  
- **Yocto / OpenEmbedded**：recipe + layer + machine，车企与地平线/高通生态常见  
- **SDK**：`environment-setup-aarch64-*` — 与你在 ptz 里手动指定交叉编译器类似，但路径由构建系统注入  

## 无板可做的两件事

1. **只读官方 Quick Start**（Yocto：`qemux86-64` 或 `qemuarm` machine）  
2. 在 Docker 里跑通 `bitbake core-image-minimal`（磁盘建议 50GB+，耗时数小时，可选）

## 在本仓库不克隆完整 Yocto 的原因

体积与下载时间长；入职后通常用 **院内镜像站 + 固定 manifest**。建议把精力先放在 lab01–lab05。

## 面试常问

- recipe 里 `SRC_URI`、`DEPENDS`、`RDEPENDS` 区别？  
- `devtool` / `bitbake -c compile -f` 在调试什么？  
- 如何把自研 daemon 打进 `IMAGE_INSTALL`？