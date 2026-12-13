# 测试与回归基准维护

在仓库根目录运行下列命令。本科模板只编译中英文示例，只有硕博模板需要比较 `.tlg` 基准。

## 常用命令

| 检查范围 | 命令 | 检查内容 |
| --- | --- | --- |
| 硕博完整测试 | `make test` | 依次执行日志回归和硕博 PDF 编译 |
| 硕博日志回归 | `make test-regression` 或 `l3build check` | 比较全部用例的日志和基准 |
| 硕博跨版本检查 | `make test-portable` | 检查配置、编号、报告字段和版面尺寸 |
| 硕博 PDF | `make graduate-previews`（旧名 `make test-pdf`） | 编译中英文论文、Biber 示例和三类中英文报告 |
| 本科 PDF | `make undergraduate-previews` | 编译中英文论文，不运行 l3build |

完整回归需要 XeLaTeX、l3build、BibTeX、Biber 和 biblatex-gb7714-2015。
编译 PDF 还需 Bash、Make 和 latexmk。硕博预览脚本使用 Python 3，会临时修改示例文件，建议先保存本地修改。
两组 PDF 均输出到 `public-test/`。

## 持续集成

GitHub Actions 在 TeX Live 2022 至 2025 的年度镜像和 `latest` 上分别运行硕博完整回归，
并编译说明书、9 份硕博预览和 2 份本科预览。发布流程运行 `make test-portable`，
并通过 `make graduate-previews` 和 `make undergraduate-previews` 生成两组预览。

每个 TeX Live 环境的 PDF 随工作流上传到 **Artifacts**，名称为 `Example-PDFs-texlive-<版本>`。
发布构建步骤见 [RELEASE.md](RELEASE.md)。

## 硕博回归用例

l3build 从 `sustechthesis.dtx` 提取硕博文档类，用 XeLaTeX 和仓库内的字体编译各用例，再与同名的 `.tlg` 基准比较。

| 用例 | 检查内容 |
| --- | --- |
| `thesis`、`english`、`reports`、`layout` | 默认选项、语言、报告字段、跨章编号、字号、行距、页边距、页码 |
| `01-title-page/` | 硕博论文、中英文、学术和专业学位封面，三类报告封面 |
| `02` 至 `05` | 评阅人及答辩委员会、中英文原创性声明与授权说明、中英文摘要和关键词 |
| `06` 至 `09` | 目录、图表清单、符号表、章节、脚注、公式与图表交叉引用 |
| `10-bibtex/`、`10-biblatex/` | BibTeX 顺序编码制与著者出版年制、Biber 顺序编码制的引用与文献表 |
| `11` 至 `14` | 附录、致谢、个人简历、双面打印时的页眉页脚 |

## 跨版本基准

排版用例通过 `\showoutput` 记录页面结构、字体和间距。各版本共用测试输入和默认
`.tlg`（当前来自 TeX Live 2026）。只有与默认输出不同的用例才在
`testfiles/baselines/TL年份/` 下保存同名基准。例如 TeX Live 2025 优先使用
`testfiles/baselines/TL2025/09-main.tlg`，文件不存在时使用 `testfiles/09-main.tlg`。
各组的用例名应保持全局唯一。CI 通过 `SUSTECH_TEXLIVE` 传入镜像标签，
本地根据 TeX Live 版本选择基准。MiKTeX 用户可先运行 `make test-portable`。

## 排查失败

本地失败时查看 `build/test/` 或 `build/test-testfiles/config-*/` 下的差异文件。
在 GitHub Actions 对应运行页面的 **Artifacts** 区域可下载各版本的诊断包，
例如 `l3build-failures-TL2025-historic` 或 `l3build-failures-latest`（保留 14 天）。
先检查 `regression.log`、`.diff` 和编译日志。确认版本差异符合预期后，
将对应的 `用例名.xetex.log` 作为该年度的 `用例名.tlg`。如果与默认基准重新一致，
删除该年度的覆盖文件。更新默认基准时使用与 `latest` 一致的环境。

## 单独运行与更新基准

沿用 [ThuThesis](https://github.com/tuna/thuthesis) 的约定，用 `.tex` 作为输入。
单独检查时，多轮编译和子目录用例需指定配置。例如：

```sh
l3build check layout
l3build check -c testfiles/config-title-page 01-title-page-master-academic-chinese
l3build check -c testfiles/config-crossref 07-figures-tables
l3build check -c testfiles/config-bibtex 10-bibtex-author-year
l3build check -c testfiles/config-biblatex 10-biblatex-numeric
```

新增用例时，可参照 `testfiles/layout.tex` 用 `\TYPE` 输出具体数值，或参照
`testfiles/14-page-style.tex` 记录整页排版。确认变更符合预期后，将上面对应命令的
`check` 换成 `save` 更新单个基准。审阅差异，重新运行 `l3build check`，并将输入和基准一起提交。

也可以使用 Bash 脚本自动选择配置。无参数或传入 `all` 会重写所有基准，
建议优先指定单个用例或分组。可选分组有 `main`、`title-page`、`crossref`、`bibtex` 和 `biblatex`。

```sh
bash testfiles/save.sh 09-main
bash testfiles/save.sh title-page
bash testfiles/save.sh all
```
