# claude-req-analysis

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill that turns client materials into structured requirement documents.

[中文](#中文说明) | [English](#english)

---

## 中文说明

### 这是什么

一个 Claude Code Skill，将客户发来的各种格式资料（图片、PDF、Excel、Word 等）自动分析并生成结构化的需求文档。

适用于接到客户需求后，快速将零散资料转化为可交付的需求分析文档。

### 核心能力

- **多格式解析** — 图片、PDF、xlsx、docx、csv、文本文件
- **行业研究** — 自动识别客户行业并进行竞品/趋势调研
- **四种文档风格** — 正式规范型 / 敏捷用户故事型 / 产品 PRD 型 / 简洁清单型
- **冲突检测** — 多份资料描述矛盾时标记冲突，不擅自裁决
- **来源可追溯** — 每条需求标注出自哪个文件
- **失败透明** — 无法解析的文件明确告知，绝不编造

### 工作流程

```
文件夹扫描 → 风格选择 → 行业研究 → 逐文件解析 → 需求合成 → 输出文档
```

每个关键节点都会暂停等待你确认后再继续。

### 安装

```bash
git clone https://github.com/chrzamz/claude-req-analysis.git
cd claude-req-analysis
bash install.sh
```

或手动复制：

```bash
cp -r skill/ ~/.claude/skills/req-analysis/
```

### 依赖

解析 Excel 和 Word 文件需要 Python 环境：

```bash
pip install openpyxl python-docx
```

没有 Python 时 skill 仍可运行，但 xlsx/docx 文件会被标记为"无法解析"。

### 使用

```
/req-analysis ~/path/to/client-materials
```

skill 会引导你完成以下步骤：

1. 确认文件清单和解析环境
2. 选择需求文档风格
3. 确认客户行业
4. 查看行业调研简报
5. 确认文件解析结果
6. 获得最终需求文档

输出文件保存在资料文件夹下：`需求分析文档.md`

### 示例输出

查看 [examples/sample-output.md](examples/sample-output.md) 了解生成效果。

### 卸载

```bash
bash uninstall.sh
```

或手动删除：

```bash
rm -rf ~/.claude/skills/req-analysis/
```

---

## English

### What is this

A Claude Code Skill that analyzes client materials (images, PDFs, Excel, Word, etc.) and generates structured requirement documents.

### Features

- **Multi-format parsing** — Images, PDF, xlsx, docx, csv, text files
- **Industry research** — Auto-identifies client industry with competitor/trend analysis
- **4 document styles** — Formal spec / Agile user stories / Product PRD / Lean checklist
- **Conflict detection** — Flags contradictions across multiple source files
- **Source traceability** — Every requirement linked to its source file
- **Transparent failures** — Unparseable files are reported, never fabricated

### Install

```bash
git clone https://github.com/chrzamz/claude-req-analysis.git
cd claude-req-analysis
bash install.sh
```

### Dependencies

For Excel/Word parsing:

```bash
pip install openpyxl python-docx
```

### Usage

```
/req-analysis ~/path/to/client-materials
```

### Uninstall

```bash
bash uninstall.sh
```

---

## Contributing

Issues and PRs are welcome. Please keep the skill prompt concise — every token counts in the context window.

## License

[MIT](LICENSE)
