# 南方科技大学本科及研究生学位论文模板 sustechthesis (SUSTech Thesis Template)

[![Actions Status](https://github.com/SUSTech-CRA/sustech-master-thesis/actions/workflows/verify-compile.yml/badge.svg)](https://github.com/SUSTech-CRA/sustech-master-thesis/actions/workflows/verify-compile.yml)
[![GitHub downloads](https://img.shields.io/github/downloads/SUSTech-CRA/sustech-master-thesis/total)](https://github.com/SUSTech-CRA/sustech-master-thesis/releases)
[![Download Analysis](https://img.shields.io/badge/Download-Analysis-blue.svg)](https://qii404.me/github-release-statistics/?repo=/SUSTech-CRA/sustech-master-thesis/)
[![GitHub commits](https://img.shields.io/github/commits-since/SUSTech-CRA/sustech-master-thesis/latest)](https://github.com/SUSTech-CRA/sustech-master-thesis/commits/master)
[![GitHub release](https://img.shields.io/github/v/release/SUSTech-CRA/sustech-master-thesis?&label=%E5%8F%91%E5%B8%83%E7%89%88)](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/latest)
[![GitHub pre-release](https://img.shields.io/github/v/release/SUSTech-CRA/sustech-master-thesis?include_prereleases&label=%E5%BC%80%E5%8F%91%E7%89%88-%E9%A2%84%E6%9E%84%E5%BB%BA)](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/tag/dev-latest)

## 下载

从 [正式版](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/latest) 或 [开发版预构建](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/tag/dev-latest) 的 **Assets** 中选择一个压缩包。文件名中的 `<版本>` 对应正式版标签（如 `v1.5.1`）或 `dev-build`。

| 适用对象 | 压缩包 | 解压后的入口 |
| --- | --- | --- |
| 本科 | `sustech-thesis-undergraduate-<版本>.zip` | 根目录的 `main.tex`、`main_english.tex` 或 `.tmu` 文件 |
| 硕博 | `sustech-thesis-graduate-<版本>.zip` | `sustechthesis-example.tex` 和 `sustechthesis-example-report.tex` |
| 全部 | `sustech-thesis-all-<版本>.zip` | 硕博模板在根目录，本科模板在 `undergraduate/` |

三个包均已包含对应的文档类，可以直接编译。GitHub 自动生成的 Source code 压缩包不含文档类，使用源码时请先[生成类文件](#开发版)。

如需先看排版效果，可直接下载同一页面的 PDF。中文和英文示例分别以 `-cn.pdf` 和 `-en.pdf` 结尾。

* 本科论文预览为 `sustechthesis-undergraduate-cn.pdf` 和 `sustechthesis-undergraduate-en.pdf`。
* 硕博论文预览为 `sustechthesis-example-cn.pdf` 和 `sustechthesis-example-en.pdf`，另有 Biber 示例、开题报告、年度考核报告、专业学位研究生实践计划和模板说明书 `sustechthesis.pdf`。

下载途径：

* 发布版：
  * [GitHub Releases](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/latest)：最新发布版的获取途径
* 开发版：
  * [预构建 Dev Build](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/tag/dev-latest)：最新预构建的获取途径，根据开发版 master 分支构建
  * [GitHub](https://github.com/SUSTech-CRA/sustech-master-thesis)：GitHub 上的源码仓库地址
  * [SUSTech-Git](https://mirrors.sustech.edu.cn/git/liziwl/sustech-master-thesis)：南方科技大学自建 Git 服务上的源码仓库地址

## 使用

### 本科毕业论文

[本科模板](undergraduate/) 引自 [sustechthesis v1.4.0](https://github.com/iydon/sustechthesis/tree/v1.4.0)。请参阅南科大教学工作部[毕业论文页面](https://tao.sustech.edu.cn/xueshengfuwu/biyelunwen/)中的《南方科技大学本科生毕业设计论文撰写规范》和中英文样例。排版要求以学校发布的撰写规范为准。

#### Liii STEM 模板

安装 [Liii STEM](https://www.liiistem.cn/install.html) 后，打开 [`SUSTech-thesis-undergraduate-v20260308.tmu`](undergraduate/SUSTech-thesis-undergraduate-v20260308.tmu) 即可编辑论文，并在软件内直接导出 PDF。

详细操作请参考 [Liii STEM 官方文档](https://liiistem.cn/docs/welcome.html)。如遇问题，可加入[南科大墨干/Liii STEM 社区（QQ群 775378763）](https://qm.qq.com/q/uY6BssNdkW) 反馈。

#### LaTeX 模板

本科模板使用独立的文档类，无需修改根目录的 `sustech-setup.tex`。开发版预构建的本科和研究生示例封面均显示提交哈希的前 7 位，例如 `vABC1234.DEV.BUILD`。

在本科模板目录中修改以下文件。使用本科独立包时，该目录就是解压后的根目录。

| 文件 | 用途 |
| --- | --- |
| `main.tex`、`main_english.tex` | 选择中英文入口，调整章节顺序 |
| `config/info.tex` | 填写论文题目、作者、院系和导师等信息 |
| `config/preamble.tex` | 加载宏包，定义命令 |
| `sections/examples/`、`sections/examples_english/` | 编辑中英文示例章节 |
| `references.bib` | 维护参考文献 |

本科模板使用 XeLaTeX 和 Biber。发布包已包含文档类。使用源码时，`make` 会自动生成文档类。如果直接用 `latexmk` 编译源码，请先在仓库根目录运行 `make cls` 或 `xetex sustechthesis.ins`。

| 操作 | 源码或全部包根目录 | 本科模板目录 |
| --- | --- | --- |
| 编译中英文论文 | `make undergraduate` | `make` 或 `make thesis` |
| 只编译中文 | `make undergraduate-cn` | `make cn` 或 `latexmk main.tex` |
| 只编译英文 | `make undergraduate-en` | `make en` 或 `latexmk main_english.tex` |
| 清理辅助文件，保留 PDF | `make clean-undergraduate` | `make clean` |
| 同时清理编译生成的 PDF | `make cleanall-undergraduate` | `make cleanall` |

在本科模板目录运行 `make viewthesis` 可预览中英文论文。也可用 `latexmk -c main.tex` 单独清理中文论文的辅助文件。

本科独立包的 `fonts/` 与 `main.tex` 在同一目录。源码和全部模板包中的本科、硕博模板共用根目录的 `fonts/`。如需单独上传本科项目到在线编辑器，请使用本科独立包。

### 硕博模板编译前的建议

1. 在撰写论文时，我们不推荐使用原有的 `sustechthesis-example.tex` 这一名称。建议将其复制一份，改为其他的名字（如 `thesis.tex` 或 `main.tex`）。需要注意，如果使用了来自 `data` 目录中的 `tex` 文件，则重命名主文件后，其顶端的 `!TeX root` 选项也需要相应修改。
2. 需要注意，如果更改了主文件的名称，则需要修改 `Makefile` 顶端的 `THESIS` 变量定义；或修改 `latexmk` 命令后的参数。
3. 如果出现中文字体找不到的编译错误或期望与 Windows 下编译的字体一致，可以设置 `font` 和 `cjk-font` 参数 为 `external`，导入包内字体。
4. ⚠️ 提交最终正式版本时，需要确保所有字体选择正确且被正确嵌入，以满足《规定》：
   * Windows 中无需特别设定。其他系统（包括在线编辑器）设置 `font` 和 `cjk-font` 参数 为 `external`。

### 切换文档类型

模板默认生成南科大学位论文。如需生成报告，修改 `sustech-setup.tex` 中 `\thusetup{...}` 里的 `type` 参数：

```latex
\thusetup{
  type = thesis,  % 改为 proposal、progress 或 practice
}
```

| `type` | 文档类型 | 编译的主文档 |
|---|---|---|
| `thesis`（默认） | 学位论文 | `sustechthesis-example.tex` |
| `proposal` | 开题报告 | `sustechthesis-example-report.tex` |
| `progress` | 年度考核报告 | `sustechthesis-example-report.tex` |
| `practice` | 专业学位研究生实践计划 | `sustechthesis-example-report.tex` |

* 报告封面的中英文由主文档 `\documentclass[...]` 中的 `language` 参数切换：`chinese`（默认）或 `english`。
* 实践计划需要额外填写 `industrial-supervisor`（业界导师）及其英文 `industrial-supervisor*`；培养层次 `training-level` 默认按 `degree` 显示“硕士”或“博士”，一般无需设置。

### 使用 LaTeX 在线编辑器
* 使用 [南科大 ShareLaTeX](https://sharelatex.cra.ac.cn/)（[校外地址](https://sharelatex-ext.cra.ac.cn/login)），使用方式与Overleaf相同，上传 zip 压缩包后，更改编译器为 `XeLaTeX`，并在主文档的头部 `\documentclass[degree=master,language=english,cjk-font=external]` 设置 `cjk-font` 参数 为 `external`。
* 使用 [LoongTeX](https://www.loongtex.com/)，上传 zip 压缩包后，选择编译的主文档，并将编译选项设置为 `XeLaTeX`。
* 使用 [TeXPage](https://www.texpage.com/)，上传 zip 压缩包后，选择编译的主文档，并将编译选项设置为 `XeLaTeX`。
* 使用 [Overleaf](https://www.overleaf.com/)（需要科学上网保证稳定使用），上传 zip 压缩包后，更改编译器为 `XeLaTeX`
  * ⚠️ 由于Overleaf将免费账户的超时时间缩短到20秒，而本项目的常规编译时间为30秒以上，因此如果您在使用免费账户，可能无法成功完成项目的编译。[Overleaf官方声明](https://www.overleaf.com/blog/changes-to-free-compile-timeouts-and-servers)

### 使用 [VSCode](https://code.visualstudio.com/) + [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)

本项目已内置 VSCode 项目配置：
* `latexmk for sustechthesis`：使用 `latexmk` 生成学位论文示例文档 sustechthesis-example.pdf
* `build cls (sustechthesis style file)`：生成 cls 文件，仅供开发者使用。**发布版** 或 **开发版-预构建** 已包含 cls 文件，无需自行生成

### 使用 Latexmk（Windows / Linux / macOS）

使用源码时，先在仓库根目录运行 `make cls` 或 `xetex sustechthesis.ins`。发布包已包含文档类。本科独立包的根目录就是下表中的 `undergraduate/`。

| 用途 | 常用命令 | 运行目录 |
| --- | --- | --- |
| 硕博论文 | `latexmk sustechthesis-example.tex` | 根目录 |
| 本科中文论文 | `latexmk main.tex` | `undergraduate/` |
| 本科英文论文 | `latexmk main_english.tex` | `undergraduate/` |
| 本科中英文论文 | `latexmk main.tex main_english.tex` | `undergraduate/` |
| 硕博报告 | `latexmk sustechthesis-example-report.tex` | 根目录 |
| 模板说明书 | `latexmk sustechthesis.dtx` | 根目录 |
| 清理中间文件，保留 PDF | `latexmk -c` | 对应模板目录 |
| 同时删除编译生成的 PDF | `latexmk -C` | 对应模板目录 |

默认生成与入口文件同名的 PDF。清理单个文档时，在命令后指定入口文件，例如 `latexmk -c main.tex` 或 `latexmk -c sustechthesis-example.tex`。

### 使用 Makefile 编译

在仓库根目录运行以下命令。默认编译硕博论文。本科独立包的命令见[本科毕业论文](#本科毕业论文)。

| 用途 | 常用命令 | 其他写法 |
| --- | --- | --- |
| 硕博论文（默认） | `make` | `make graduate`、`make thesis` |
| 本科中英文论文 | `make undergraduate` | |
| 全部论文示例（含本科和硕博） | `make all` | |
| 硕博报告 | `make report` | |
| 模板说明书 | `make doc` | `l3build doc` |
| 说明书和硕博论文 | `make doc graduate` | `make doc thesis` |
| 说明书和全部论文示例（含本科和硕博） | `make all-dev` | `make doc all` |
| 生成本科和硕博文档类 | `make cls` | `xetex sustechthesis.ins` |
| 统计硕博论文字数 | `make wordcount` | |
| 硕博预览（中英文论文、Biber 示例和三类中英文报告） | `make graduate-previews` | `make test-pdf` |
| 本科预览（中英文论文） | `make undergraduate-previews` | |
| 硕博回归测试和 PDF 编译测试 | `make test` | |
| 仅运行硕博日志回归测试 | `make test-regression` | `l3build check` |
| 跨版本检查配置、编号、报告字段和版面尺寸 | `make test-portable` | |
| 清理中间文件，保留 PDF | `make clean` | |
| 同时删除生成的 PDF、文档类和发布产物 | `make cleanall` | |

独立包只编译本包内的论文。报告需单独运行 `make report`。两组预览 PDF 均保存在 `public-test/`。

`make cls` 将硕博文档类生成在根目录，本科文档类生成在 `undergraduate/`。`l3build doc` 在 `build/doc/` 中编译说明书，再将 `sustechthesis.pdf` 复制到根目录。

### 维护回归测试

在仓库根目录运行 `l3build check`。测试从 `sustechthesis.dtx` 提取模板类，
用 XeLaTeX 和仓库内的字体编译各用例，并与同名的 `.tlg` 基准比较。
完整检查还需要 BibTeX、Biber 和 biblatex-gb7714-2015。
PDF 测试需要 Bash、Make、Python 3 和 latexmk，运行时会临时修改示例文件。

| 用例 | 检查内容 |
| --- | --- |
| `thesis`、`english`、`reports`、`layout` | 默认选项、语言、报告字段、跨章编号、字号、行距、页边距、页码 |
| `01-title-page/` | 硕博论文、中英文、学术和专业学位封面，三类报告封面 |
| `02` 至 `05` | 评阅人及答辩委员会、中英文原创性声明与授权说明、中英文摘要和关键词 |
| `06` 至 `09` | 目录、图表清单、符号表、章节、脚注、公式与图表交叉引用 |
| `10-bibtex/`、`10-biblatex/` | BibTeX 顺序编码制与著者出版年制、Biber 顺序编码制的引用与文献表 |
| `11` 至 `14` | 附录、致谢、个人简历、双面打印时的页眉页脚 |

GitHub Actions 在 TeX Live 2022 至 2025 的年度镜像和 `latest` 上分别运行硕博完整回归，
并编译说明书、9 份硕博预览和 2 份本科预览。发布流程运行 `make test-portable`，
并通过 `make graduate-previews` 和 `make undergraduate-previews` 生成两组预览。

排版用例通过 `\showoutput` 记录页面结构、字体和间距。各版本共用测试输入和默认
`.tlg`（当前来自 TeX Live 2026）。只有与默认输出不同的用例才在
`testfiles/baselines/TL年份/` 下保存同名基准。例如 TeX Live 2025 优先使用
`testfiles/baselines/TL2025/09-main.tlg`，文件不存在时使用 `testfiles/09-main.tlg`。
各组的用例名应保持全局唯一。CI 通过 `SUSTECH_TEXLIVE` 传入镜像标签，
本地根据 TeX Live 版本选择基准。MiKTeX 用户可先运行 `make test-portable`。

本地失败时查看 `build/test/` 或 `build/test-testfiles/config-*/` 下的差异文件。
在 GitHub Actions 对应运行页面的 **Artifacts** 区域可下载各版本的诊断包，
例如 `l3build-failures-TL2025-historic` 或 `l3build-failures-latest`（保留 14 天）。
先检查 `regression.log`、`.diff` 和编译日志。确认版本差异符合预期后，
将对应的 `用例名.xetex.log` 作为该年度的 `用例名.tlg`。如果与默认基准重新一致，
删除该年度的覆盖文件。更新默认基准时使用与 `latest` 一致的环境。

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

### 使用 Docker 编译

#### TeX Live
TeX Live镜像比较大，但是兼容性较好。
```shell
# 进入容器
docker run -it --rm \
  -v "$(pwd)":/thesis \
  -u $(id -u):$(id -g) \
  -e XDG_CACHE_HOME="$(mktemp -d)" \
  -w /thesis \
  texlive/texlive:latest \
  bash

# 后续使用 Latexmk 或 Makefile 编译
```

#### MiKTeX
MiKTeX 的镜像更小，拉取镜像时间更短，但是依赖包按需加载，首次编译时间较长，不支持Makefile，需要使用 Latexmk 编译。

```shell
# 进入容器
docker run -it --rm \
  -v miktex:/var/lib/miktex \
  -v "$(pwd)":/thesis \
  -e MIKTEX_UID=$(id -u) \
  -w /thesis \
  miktex/miktex:essential \
  bash

# 后续使用 Latexmk 编译
```

### 相关资料

- [模板操作指南视频教程（Bilibili）](https://www.bilibili.com/video/BV1JU4y1g7bH)
  - P1: LaTeX 写作模版获取，时长03:18
  - P2: Overleaf 写作实操指南，时长39:33
  - P3: LaTeX 入门及本地环境搭建指南，时长07:58
- [模板使用培训材料（PDF）](https://github.com/SUSTech-CRA/latex-talk-master)

## 模板结构

### 文档内容
* `sustech-setup.tex` 示例文档基本配置（论文标题、作者等元数据）
* `sustechthesis-example.tex` 学位论文示例文档
* `sustechthesis-example-report.tex` 报告示例文档，包括开题报告，年度考核报告，专业学位研究生实践计划
* `data/` 示例文档章节具体内容
* `figures/` 示例文档图片目录
* `ref/` 示例文档参考文献目录

### 样式控制
* `sustechthesis.cls` 模板类文件，由同名 dtx 文件和 ins 文件生成（开发版不含，运行时生成）
* `sustechthesis-*.bst` BIBTEX 参考文献表样式文件

### 编译脚本
* `Makefile` 构建脚本
* `latexmkrc` latexmk 配置文件

## 升级

### 发布版

下载对应的发布包，保留自己的论文正文和配置文件。升级时同步更新包根目录的 `fonts/`。旧版本科包中 `fonts/times/` 下的四个字体已移到 `fonts/`，请以新包的目录结构和文件名大小写为准。

* 本科 LaTeX 模板更新 `main.tex` 所在目录中的 `sustechthesis-undergraduate.cls`。
* 硕博模板更新根目录的 `sustechthesis.dtx`、`sustechthesis.ins` 和 `sustechthesis.cls`。
* 使用全部模板包时，按上述目录分别更新。

### 开发版

从 GitHub clone 项目源码或下载源码 zip 包，在项目目录下执行以下命令生成 `sustechthesis.cls` 等模板文件：

```shell
xetex sustechthesis.ins
```

## 更新日志

每个版本的详细更新日志，请见 [CHANGELOG.md](CHANGELOG.md)。模板使用说明（sustechthesis.pdf）中也包含了这一内容。

维护者发布正式版本时，请遵循 [RELEASE.md](RELEASE.md) 中的流程。

## 问题反馈

在遇到模板问题时，请按以下步骤排查：

1. 在 [CHANGELOG.md](CHANGELOG.md) 查看该问题是否已经修复但未发布；
   * 若是，则可以使用仓库中的[预构建的开发版](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/tag/dev-latest)解决问题
2. 在 [GitHub Issue](https://github.com/SUSTech-CRA/sustech-master-thesis/issues) 中搜索该问题的关键词；
3. 在你确定这是一个新问题时：
   * 对于模板 bug、请求新功能、文档笔误等提出新 [issue](https://github.com/SUSTech-CRA/sustech-master-thesis/issues/new/choose)
4. 如果导师或院系有额外要求，请一同附上要求原文或格式（如《撰写规范》）截图。

* 南科大研究生模板反馈群：320971126
* 南科大LaTeX学习交流群：119667812

## 致谢

* 本模板基于清华大学模板 [ThuThesis v7.1.0](https://github.com/tuna/thuthesis/releases/tag/v7.1.0) 修改。
* 本模板根据南方科技大学研究生院发布的 [《研究生学位论文写作指南》](https://gs.sustech.edu.cn/#/common/index?current_id=9&id=161&article_id=19) 编写，如有冲突以官网规定为准。
  * 如果范例中存在与《写作指南》中的规定不符之处，以《写作指南》中的文字叙述为准。
