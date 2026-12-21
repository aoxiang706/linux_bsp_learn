# Lab02 — 内核模块

## 目标

走通 **与真机驱动相同的编译/加载路径**（在本机内核上验证）。

## 前置

Ubuntu 22.04 + 6.8 内核编模块需要 **gcc-12**（与内核一致）：

```bash
sudo apt install gcc-12
```

## 步骤

```bash
make
# 需要 root：
sudo insmod hello_bsp.ko
dmesg | tail -5
sudo rmmod hello_bsp
```

## 延伸（有板 / 有厂商 SDK 时）

- 用 **相同源码** 在厂商 kernel tree 的 `M=` 外编，或放入 `drivers/` 编进镜像。  
- 学 `platform_driver` + `of_match_table` 与 lab01 DTS 的 `compatible` 对齐。

## 注意

`insmod` 只能用于 **版本匹配** 的内核；板端必须用该板内核源码树编译。