# Lab05 — 启动链与分区（阅读 + 自测）

## 1. 画出启动顺序（纸笔或 Markdown）

填空：

```text
上电 → ______ → ______ → 加载 kernel Image + dtb → ______ → init/systemd → AD 栈
```

参考要点（ARM 车载常见）：

- **BootROM** 校验 SPL/BL2  
- **ATF / OP-TEE**（部分平台）  
- **U-Boot** 或 **UEFI**  
- **kernel** `console=ttyAMA0 root=/dev/mmcblk0pX`  
- **initramfs** 是否解密根分区、挂盘  

## 2. 分区表模板

见 [`partition-layout.example`](partition-layout.example) — 对照 OTA A/B 思考 `slot` 标记。

## 3. 自检题

1. DTB 与 kernel 不匹配时，典型现象是什么？  
2. `rootwait` 在内核 cmdline 里解决什么问题？  
3. Yocto 里 `IMAGE_BOOT_FILES` 通常包含哪些文件？  
4. Secure Boot 失败时，U-Boot 往往 **不会有** 哪一类输出？

答案提示在 [`answers.md`](answers.md)（先自己做）。

## 4. 与英伟达 / 地平线文档对照

拿到官方 PDF 后，用本节图示 **逐格对齐** 他们的名词（L4T、cboot、kernel-dtb 等）。