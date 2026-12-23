# DTS / DTB / dtc

> 类型：概念（跨 lab）  
> 更新：2026-12-21

## 三个名词分别是什么

```text
virt-adc-sensor.dts   ──dtc compile──►  virt-adc-sensor.dtb   ──Bootloader/内核──►  驱动 probe
     ▲                         │
     │                         └── 可 decompile 回 .decompiled.dts（核对用，非源码）
     └── 人编辑的源文件
```

| 名词 | 全称/含义 | 格式 | 谁用 |
|------|-----------|------|------|
| **DTS** | Device Tree **Source** | 文本（类 C 语法） | 工程师编写、Git 管理 |
| **DTB** | Device Tree **Blob** | 二进制 | U-Boot / 内核启动时读取 |
| **dtc** | Device Tree **Compiler** | 命令行工具 | `dts → dtb`，也可 `dtb → dts` 反编译 |

**不是 JSON/YAML**：属性用 `name = <cell cell ...>;`，字符串 `"..."`，节点用 `{ }` 嵌套。

## dtc 常用参数（本仓库 Makefile）

```bash
dtc -I dts -O dtb -o virt-adc-sensor.dtb virt-adc-sensor.dts
dtc -I dtb -O dts -o virt-adc-sensor.decompiled.dts virt-adc-sensor.dtb
```

## DTS 里常见属性（Lab01 对齐）

| 属性 | 作用 |
|------|------|
| `compatible` | 匹配内核驱动 |
| `reg` | MMIO 或总线地址 |
| `#address-cells` / `#size-cells` | `reg` 的 cell 个数 |
| `interrupts` / `interrupt-parent` | 中断 |
| `status` | `"okay"` / `"disabled"` |
| `*-gpios` | GPIO 引用 |

## 参见

- 实验：[../labs/lab01-dts.md](../labs/lab01-dts.md)
- 真机 DTB/FDT：[../platform/jetson-agx-orin/boot-extlinux-fdt.md](../platform/jetson-agx-orin/boot-extlinux-fdt.md)