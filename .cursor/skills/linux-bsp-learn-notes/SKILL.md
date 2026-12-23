---
name: linux-bsp-learn-notes
description: >-
  Organize and write personal learning notes under linux_bsp_learn/notes with
  taxonomy (concepts, labs, platform). Use when the user asks to record notes,
  update 笔记, reorganize notes, or when finishing a lab/AGX session that should
  be documented in this repository.
---

# linux_bsp_learn 笔记规范

## Instructions

1. **Before writing**：打开 [notes/README.md](../../notes/README.md)，确认主题应落在 `concepts/`、`labs/` 或 `platform/<name>/`。
2. **Pick or create one file**：一主题一文件，`kebab-case.md`。禁止在根目录 `notes/` 下新增扁平编号文件（旧 `01-`、`10-` 已迁移）。
3. **Front matter**（文首引用块）：
   ```markdown
   > 类型：概念 | 实验 | 平台  
   > 更新：YYYY-MM-DD  
   > 关联：labs/lab01-dts/ 或 ssh host、docs/xx.md
   ```
4. **Structure**：标题 → 简短定义 → 表格/代码块 → `## 参见` 链接相关笔记。
5. **Labs 笔记**（`labs/labNN-*.md`）：checkbox 进度、改动对照表、一句话总结；平台细节链到 `platform/` 而非全文粘贴。
6. **Platform 笔记**（如 `platform/jetson-agx-orin/`）：硬件栈、FDT、bootargs、SSH 命令与实测值；与 lab 虚拟板对比用表格。
7. **After edit**：更新 `notes/README.md` 的「文档地图」表（新增/重命名时必做）。
8. **Do not**：复制 `docs/` 全文；粘贴密码/令牌；把无关话题塞进同一文件。

## Examples

**新增 Jetson 话题**：创建 `notes/platform/jetson-agx-orin/<topic>.md`，在 `labs/lab01-dts.md` 只保留一行「参见」。

**Lab03 完成后**：新建 `notes/labs/lab03-mmio.md`，文首关联 `labs/lab03-mmap-sim/mmio_sim.c` 与 NP 寄存器联想。

## Performance Notes

- 优先增量更新已有专题文件，而不是新建重复主题。
- 大段终端输出：摘要进表格，原文不整段入库。

## Troubleshooting

- **不知道放哪**：通用定义 → `concepts/`；做完 lab → `labs/`；SSH 真机 → `platform/`。
- **与讲义重复**：删笔记中重复段落，改链 `docs/xx.md`。