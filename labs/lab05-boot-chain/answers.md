# Lab05 参考答案（简）

1. **DTB/kernel 不匹配**：启动早期 panic、设备全无（无串口/无网）、`Unable to mount root fs` 等怪异组合。  
2. **rootwait**：根设备驱动异步 probe 时等待块设备出现，避免 mount 失败。  
3. **IMAGE_BOOT_FILES**：常见含 `Image`、`*.dtb`、`extlinux.conf` 或 `boot.scr`、initramfs（视 machine）。  
4. **Secure Boot 失败**：可能 **没有任何应用层 log**，仅 ROM 错误或 U-Boot 拒绝加载。