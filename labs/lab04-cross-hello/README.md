# Lab04 — 交叉编译（贴近 AGX 板端）

```bash
make
make inspect
```

`file` 应显示 `ARM aarch64`。与 `ptz100_agx` 使用同一类工具链 `aarch64-linux-gnu-gcc`。

可选：拷到板子运行（需 glibc 兼容，或改为静态链接练习）：

```bash
aarch64-linux-gnu-gcc -static -O2 -DBSP_LAB_ARM64 -o hello_static main.c
```