# 湖南大学2026级硕士毕业论文LaTeX模板

这是一个基于现有 `hnuthesis.cls` 的通用模板仓库，包含主版与盲审版入口文件，适用于湖南大学硕士学位论文（2026 级）。

## 目录结构
- `main.tex`: 正式版入口
- `blind.tex`: 盲审版入口（隐藏作者等信息）
- `hnuthesis.cls`: 论文类文件
- `hnunumerical.bst`: 参考文献样式
- `references.bib`: 正式版参考文献库
- `blind-references.bib`: 盲审版参考文献库
- `chapters/`: 章节内容
- `figures/`: 插图目录（包含封面所需校徽图）
- `simsun.ttc`/`simhei.ttf`: 可选本地字体文件（无系统字体时用于编译）
- `*.pdf`: 学校规范与示例文档（见下）

## 编译方式
推荐使用 XeLaTeX + BibTeX：

```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

盲审版：

```bash
xelatex blind.tex
bibtex blind
xelatex blind.tex
xelatex blind.tex
```

## 字体说明
`hnuthesis.cls` 默认优先使用系统字体（Times New Roman / SimSun / SimHei）。
如需在无系统字体环境编译，可使用仓库内的 `simsun.ttc`/`simhei.ttf`，或在 `hnuthesis.cls` 中配置替代字体（如 Noto CJK）。

## 使用说明
1. 在 `main.tex` 填写作者信息与论文题目。
2. 修改 `chapters/` 下各章节内容。
3. 将图片放入 `figures/` 并在章节中引用。

## 规范与示例（PDF）
以下文档为学校 2026 年最新规范与示例，请在排版与盲审格式检查时优先对照：
- `(2023级) 2026年学位论文报告示例_研究生学位论文写作规范.pdf`
- `(2023级) 2026年湖南大学研究生学位论文或实践成果撰写规范 湖大研字〔2025〕17 号.pdf`
- `(2023级) 2026年研究生学位论文盲审格式和要求.pdf`

## 免责声明
本模板仅用于学术写作排版参考，最终格式请以学校最新规范为准。
