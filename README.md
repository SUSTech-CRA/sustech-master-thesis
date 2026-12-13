# 南方科技大学本科及研究生学位论文模板 sustechthesis (SUSTech Thesis Template)

[![Actions Status](https://github.com/SUSTech-CRA/sustech-master-thesis/actions/workflows/verify-compile.yml/badge.svg)](https://github.com/SUSTech-CRA/sustech-master-thesis/actions/workflows/verify-compile.yml)
[![GitHub downloads](https://img.shields.io/github/downloads/SUSTech-CRA/sustech-master-thesis/total)](https://github.com/SUSTech-CRA/sustech-master-thesis/releases)
[![Download Analysis](https://img.shields.io/badge/Download-Analysis-blue.svg)](https://qii404.me/github-release-statistics/?repo=/SUSTech-CRA/sustech-master-thesis/)
[![GitHub commits](https://img.shields.io/github/commits-since/SUSTech-CRA/sustech-master-thesis/latest)](https://github.com/SUSTech-CRA/sustech-master-thesis/commits/master)
[![GitHub release](https://img.shields.io/github/v/release/SUSTech-CRA/sustech-master-thesis?&label=%E5%8F%91%E5%B8%83%E7%89%88)](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/latest)
[![GitHub pre-release](https://img.shields.io/github/v/release/SUSTech-CRA/sustech-master-thesis?include_prereleases&label=%E5%BC%80%E5%8F%91%E7%89%88-%E9%A2%84%E6%9E%84%E5%BB%BA)](https://github.com/SUSTech-CRA/sustech-master-thesis/releases/tag/dev-latest)

<details>
<summary>目录</summary>

- [下载](#下载)
- [使用](#使用)
  - [本科毕业论文](#本科毕业论文) · [Liii STEM](#liii-stem-模板) · [LaTeX](#latex-模板)
  - [硕博学位论文](#硕博学位论文) · [切换文档类型](#切换文档类型)
  - [在线编辑器](#使用-latex-在线编辑器) · [VS Code](#使用-vs-code-编译)
  - [Latexmk](#使用-latexmk-编译) · [Makefile](#使用-makefile-编译) · [Docker](#使用-docker-编译)
  - [相关资料](#相关资料)
- [模板结构](#模板结构)
- [升级](#升级) · [更新日志](#更新日志)
- [问题反馈](#问题反馈) · [致谢](#致谢)
- [测试指南](TESTING.md) · [发布流程](RELEASE.md)

</details>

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

开发版预构建来自 `master` 分支，示例封面显示提交哈希的前 7 位，如 `vABC1234.DEV.BUILD`。源码可从 [GitHub](https://github.com/SUSTech-CRA/sustech-master-thesis) 或 [SUSTech-Git](https://mirrors.sustech.edu.cn/git/liziwl/sustech-master-thesis) 获取。

## 使用

编译和清理命令见 [Latexmk](#使用-latexmk-编译) 或 [Makefile](#使用-makefile-编译)。

### 本科毕业论文

[本科模板](undergraduate/) 引自 [sustechthesis v1.4.0](https://github.com/iydon/sustechthesis/tree/v1.4.0)。请参阅南科大教学工作部[毕业论文页面](https://tao.sustech.edu.cn/xueshengfuwu/biyelunwen/)中的《南方科技大学本科生毕业设计论文撰写规范》和中英文样例。排版要求以学校发布的撰写规范为准。

#### Liii STEM 模板

安装 [Liii STEM](https://www.liiistem.cn/install.html) 后，打开 [`SUSTech-thesis-undergraduate-v20260308.tmu`](undergraduate/SUSTech-thesis-undergraduate-v20260308.tmu) 即可编辑论文，并在软件内直接导出 PDF。

详细操作请参考 [Liii STEM 官方文档](https://liiistem.cn/docs/welcome.html)。如遇问题，可加入[南科大墨干/Liii STEM 社区（QQ群 775378763）](https://qm.qq.com/q/uY6BssNdkW) 反馈。

#### LaTeX 模板

本科模板使用 XeLaTeX 和 Biber。请在本科模板目录中修改以下文件，无需修改硕博模板的 `sustech-setup.tex`。本科独立包使用解压后的根目录，源码和全部包使用 `undergraduate/`。

| 文件 | 用途 |
| --- | --- |
| `main.tex`、`main_english.tex` | 选择中英文入口，调整章节顺序 |
| `config/info.tex` | 填写论文题目、作者、院系和导师等信息 |
| `config/preamble.tex` | 加载宏包，定义命令 |
| `sections/examples/`、`sections/examples_english/` | 编辑中英文示例章节 |
| `references.bib` | 维护参考文献 |

源码和全部包中的本科、硕博模板共用根目录的 `fonts/`，请保留目录结构。在线编辑时建议上传本科独立包。

### 硕博学位论文

在 `sustech-setup.tex` 中填写论文信息，在 `data/` 中编辑章节。建议将 `sustechthesis-example.tex` 复制为自己的主文档，例如 `thesis.tex`。重命名后，请同步更新章节文件中的 `!TeX root`，以及 Makefile 的 `THESIS` 变量或 Latexmk 命令中的文件名。

在非 Windows 系统、在线编辑器或系统缺少字体时，将主文档的 `font` 和 `cjk-font` 设为 `external`，使用包内字体。提交前请确认 PDF 中的字体已正确嵌入。

#### 切换文档类型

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

将对应的独立包上传到 [南科大 ShareLaTeX](https://sharelatex.cra.ac.cn/)（[校外地址](https://sharelatex-ext.cra.ac.cn/login)）、[LoongTeX](https://www.loongtex.com/)、[TeXPage](https://www.texpage.com/) 或 [Overleaf](https://www.overleaf.com/)，选择[下载表格](#下载)中的主文档，并将编译器设为 XeLaTeX。使用 Overleaf 免费账户时请留意[编译超时限制](https://www.overleaf.com/blog/changes-to-free-compile-timeouts-and-servers)。

### 使用 VS Code 编译

在 [VS Code](https://code.visualstudio.com/) 中安装 [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)，打开仓库根目录。首次使用源码时，先运行 `build cls (sustechthesis style file)`，随后打开主文档，选择 `latexmk for sustechthesis` 编译。

### 使用 Latexmk 编译

Windows、Linux 和 macOS 均可使用下列命令。直接编译源码前，请先[生成文档类](#开发版)。

| 用途 | 常用命令 | 运行目录 |
| --- | --- | --- |
| 硕博论文 | `latexmk sustechthesis-example.tex` | 根目录 |
| 本科中文论文 | `latexmk main.tex` | 本科模板目录 |
| 本科英文论文 | `latexmk main_english.tex` | 本科模板目录 |
| 本科中英文论文 | `latexmk main.tex main_english.tex` | 本科模板目录 |
| 硕博报告 | `latexmk sustechthesis-example-report.tex` | 根目录 |
| 模板说明书 | `latexmk sustechthesis.dtx` | 根目录 |
| 清理中间文件，保留 PDF | `latexmk -c` | 对应模板目录 |
| 同时删除编译生成的 PDF | `latexmk -C` | 对应模板目录 |

默认生成与入口文件同名的 PDF。清理单个文档时，在命令后指定入口文件，例如 `latexmk -c main.tex` 或 `latexmk -c sustechthesis-example.tex`。

### 使用 Makefile 编译

使用源码时，Make 会自动生成文档类。根目录默认编译硕博论文，本科模板目录默认编译中英文论文。

| 用途 | 仓库或全部包根目录 | 本科模板目录 |
| --- | --- | --- |
| 硕博论文（根目录默认） | `make`、`make graduate` 或 `make thesis` | — |
| 本科中英文论文 | `make undergraduate` | `make` 或 `make thesis` |
| 本科中文论文 | `make undergraduate-cn` | `make cn` |
| 本科英文论文 | `make undergraduate-en` | `make en` |
| 编译并打开本科中英文论文 | — | `make viewthesis` |
| 仅清理本科中间文件 | `make clean-undergraduate` | `make clean` |
| 同时删除本科编译生成的 PDF | `make cleanall-undergraduate` | `make cleanall` |

以下命令在根目录运行。硕博独立包只提供硕博相关功能。

| 用途 | 常用命令 | 其他写法 |
| --- | --- | --- |
| 全部论文示例（含本科和硕博） | `make all` | |
| 说明书和全部论文示例（含本科和硕博） | `make all-dev` | `make doc all` |
| 硕博报告 | `make report` | |
| 模板说明书 | `make doc` | `l3build doc` |
| 说明书和硕博论文 | `make doc graduate` | `make doc thesis` |
| 生成本科和硕博文档类 | `make cls` | `xetex sustechthesis.ins` |
| 统计硕博论文字数 | `make wordcount` | |
| 硕博论文、Biber 示例和报告预览 | `make graduate-previews` | |
| 本科中英文论文预览 | `make undergraduate-previews` | |
| 清理中间文件，保留 PDF | `make clean` | |
| 同时删除生成的 PDF、文档类和发布产物 | `make cleanall` | |

报告需单独编译。两组预览 PDF 均保存在 `public-test/`。`l3build doc` 在 `build/doc/` 中编译说明书，再将 `sustechthesis.pdf` 复制到根目录。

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
* `undergraduate/` [本科模板及配置文件](#本科毕业论文)
* `sustech-setup.tex` 示例文档基本配置（论文标题、作者等元数据）
* `sustechthesis-example.tex` 学位论文示例文档
* `sustechthesis-example-report.tex` 报告示例文档，包括开题报告，年度考核报告，专业学位研究生实践计划
* `data/` 示例文档章节具体内容
* `figures/` 示例文档图片目录
* `ref/` 示例文档参考文献目录

### 样式控制
* `sustechthesis.cls` 硕博文档类
* `undergraduate/sustechthesis-undergraduate.cls` 本科文档类
* `fonts/` 本科和硕博模板共用的字体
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

克隆仓库或下载源码后，在根目录运行 `make cls` 或 `xetex sustechthesis.ins`，生成[两份文档类](#样式控制)。

## 更新日志

每个版本的详细更新日志，请见 [CHANGELOG.md](CHANGELOG.md)。模板使用说明（sustechthesis.pdf）中也包含了这一内容。

发布正式版本前，请参阅[发布流程](RELEASE.md)。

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
