# Lab01 — 设备树（DTS/DTC）

## 目标

- 理解 `compatible`、`reg`、`interrupts`、`status`  
- 会用 `dtc` 编译/反编译  
- 能发现 deliberate 错误（见 `broken-example.dts`）

## 步骤

```bash
make
make decompile
make check
```

## 练习

1. 修改 `virt-adc-sensor.dts` 里 ADC 的 `reg`，再次 `make`，用 `fdtdump` 或反编译查看变化。  
2. 打开 `broken-example.dts`，预测编译/引导会怎样失败（不要合入 build，仅阅读）。  
3. 对照你熟悉的 **UART 云台**：在 DTS 里找到 `serial` 节点需要哪些属性（查内核 `Documentation/devicetree/bindings/serial`）。

## 智驾场景联想

域控板上 **相机 sensor、雷达以太网 PHY、CAN 控制器** 都在 DTS 里挂节点；bring-up 第一天通常是 **串口 + eMMC + 网口** 三件套在 DTS 里正确。