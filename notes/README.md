# 学习笔记索引

个人笔记，与仓库 **`docs/`（讲义）** 分离；可提交 GitHub。

**组织原则：** 分门别类、一文一题、文首元数据、文末「参见」链接，避免单文件堆杂。

## 目录 taxonomy

```text
notes/
├── README.md                 ← 本索引（新增笔记前先查）
├── concepts/                 ← 跨实验的概念（dtc、启动链术语…）
├── labs/                     ← 按 lab 编号：练习记录 + 小结
└── platform/                 ← 真机 / 厂商栈
    └── jetson-agx-orin/      ← Spotter AGX（192.168.2.132）
```

| 类型 | 放什么 | 不要放什么 |
|------|--------|------------|
| **concepts/** | 可复用的定义、对比表 | 某次 SSH 的完整日志 |
| **labs/** | checklist、改动表、和 lab 源码路径 | 整篇讲义复制 |
| **platform/** | 指定板子的 FDT、bootargs、硬件栈 | 与板无关的泛泛而谈 |

## 当前文档地图

| 路径 | 内容 |
|------|------|
| [concepts/dtc-dts-dtb.md](concepts/dtc-dts-dtb.md) | DTS / DTB / dtc |
| [labs/lab01-dts.md](labs/lab01-dts.md) | Lab01 练习与 AGX 对照摘要 |
| [platform/jetson-agx-orin/soc-som-carrier.md](platform/jetson-agx-orin/soc-som-carrier.md) | SoC / SOM / 载板套娃 |
| [platform/jetson-agx-orin/boot-extlinux-fdt.md](platform/jetson-agx-orin/boot-extlinux-fdt.md) | FDT、bootargs、bus@0 |

## 新笔记怎么写

1. **定类型** → 放进 `concepts/`、`labs/` 或 `platform/<板型>/`。
2. **文件名** → `kebab-case.md`，一文件一主题（如 `soc-som-carrier.md`）。
3. **文首 3 行** → 标题、`> 类型`/`更新`/`关联`（lab 或设备）。
4. **正文** → 表格 + 短段落；长 ASCII 图单独一节。
5. **文末** → `## 参见` 链到相关笔记或 `docs/`、`labs/`。
6. **更新本 README** 的「文档地图」表。

Agent 写笔记时遵循项目 skill：`.cursor/skills/linux-bsp-learn-notes/SKILL.md`  
规则：`.cursor/rules/linux-bsp-learn-notes.mdc`

## 编译（与笔记无关）

```bash
./scripts/docker-lab01.sh   # 宿主机
make -C labs/lab01-dts all decompile check   # 已在 docker-shell 内
```