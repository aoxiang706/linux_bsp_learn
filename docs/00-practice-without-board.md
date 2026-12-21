# 无开发板怎么练？原理 + 一条龙练习

## 核心思路：练的是「流程与概念」，不是某一颗 Orin/J5 的真机

真机 BSP 需要：引脚、电源、烧录器、厂商闭源镜像。  
本仓库在 **x86 Ubuntu 本机** 用 **等价替代品** 练同样的肌肉记忆：

| 真机 BSP 动作 | 无板替代 | 本仓库 |
|---------------|----------|--------|
| 写/改设备树，编 DTB | 用 `dtc` 编虚拟板 DTS | lab01 |
| 编驱动/模块，insmod，看 dmesg | 针对 **本机正在跑的内核** 编 `.ko` | lab02 |
| 读写硬件寄存器 | 用共享内存 **仿真寄存器窗口** | lab03 |
| 为板端编 aarch64 程序 | **交叉编译** + `file/readelf` 检查 | lab04 |
| 理解启动与 OTA 分区 | 阅读 + 自测题 | lab05 |
| 启动一整块 ARM 板 | 可选 **QEMU**（公有 vexpress 等） | `reference/qemu-vexpress.md` |

**做不到的无板替代**（入职有板后再做）：改真实 pinmux、调相机 MIPI、烧 eMMC、对接厂商 Secure Boot。

---

## 十分钟一条龙（现在就能敲）

```bash
cd /home/skyfend/ptz100_agx_code/linux_bsp

./scripts/check-env.sh          # 看缺啥（gcc-12、qemu 可选）
make practice                   # 自动跑 lab01/03/04 可无板部分

# lab02 需先：sudo apt install gcc-12
make lab02
sudo insmod labs/lab02-kmod/hello_bsp.ko
dmesg | tail -3
sudo rmmod hello_bsp

# lab01 深入
make -C labs/lab01-dts decompile
less labs/lab01-dts/virt-adc-sensor.dts

# lab05
less labs/lab05-boot-chain/README.md
```

---

## 建议练习节奏（转岗入职前 2～4 周）

### 第 1 遍：跟命令走通

1. lab01：`make lab01` → 改 `virt-adc-sensor.dts` 里 UART 的 `clock-frequency` → 再 `make` → `make decompile` 对比。  
2. lab03：`make -C labs/lab03-mmap-sim run`，对照源码看 `REG_*` 与 NP 时代「写引擎寄存器」的异同。  
3. lab04：`make -C labs/lab04-cross-hello inspect`，确认输出含 `ARM aarch64`。

### 第 2 遍：和自己经历挂钩（写在笔记里即可）

- lab01：给 `can0` 加 `status = "disabled"`，理解「设备未使能」在 DTS 层的表达。  
- lab03：画一张图：用户态 `mmap` ↔ 内核 `ioremap` ↔ DTS `reg`。  
- lab05：把 `partition-layout.example` 和 `host_computer` 出厂态、agx OTA 联想一下。

### 第 3 遍：lab02 + 阅读

- 装 `gcc-12` 后走通 **编 ko → insmod → dmesg → rmmod**（入职后编板端驱动是同一路径，只是 `KDIR` 换成厂商内核树）。  
- 读 `docs/01-roadmap.md`、`reference/np-lpm-em-primer.md`。

---

## 和「联调」的关系

- **本仓库内的联调**：lab03 程序内部即「写寄存器 → 读状态」；lab02 是 **用户态 insmod 与内核 log 联调**。  
- **和 ptz100_agx 的联调**（仍无需新购开发板）：  
  - 用现有 **AGX 真机** 跑 `lab04` 产出的 `hello_aarch64`（若你手边有 Spotter 设备，这是最容易的「上一块板」）。  
  - 在 agx 上执行：`ls /proc/device-tree/`、`cat /proc/device-tree/model`（需 root 或权限），把 lab01 的 DTS 概念和真机树对照。  
- **QEMU**：安装 `setup-deps.sh` 后可做「串口出 kernel log」体验，见 `reference/qemu-vexpress.md`（需自备或下载公有内核/镜像）。

---

## 常见问题

**Q：交叉编译的程序为什么本机不能直接运行？**  
A：指令集是 aarch64，本机是 x86_64。用 `qemu-user-static` 可模拟执行简单程序（可选：`sudo apt install qemu-user-static && qemu-aarch64-static labs/lab04-cross-hello/hello_aarch64`）。

**Q：lab02 的模块能放到 AGX 上吗？**  
A：不能直接用。`.ko` 必须 against **板子正在运行的那棵内核** 编译。流程学过即可，换 `KDIR` 指向厂商内核源码。

**Q：这和入职后的 BSP 工作差多远？**  
A：差在 **厂商内核树、真实 DTS、烧录与示波器级硬件**；不差在 **DTS 语法、模块流程、交叉编译、启动链词汇**——面试转岗后第一周会轻松很多。