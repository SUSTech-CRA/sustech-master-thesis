# 本科毕业论文模板

本目录来自 `SUSTech-CRA/sustechthesis` 的本科论文模板，源版本为 v1.4.0
（提交 `8a2fb7559dcdbe7d014a66d1d8e0dbc44db60bb9`）。

为与仓库根目录的硕士论文文档类共存，本科文档类命名为
`sustechthesis-undergraduate.cls`；两个入口文件已相应调整。除类名、两处错误标签和
docstrip 生成头外，文档类实现与参考版本一致。

## 构建

在本目录运行：

```powershell
latexmk main.tex
latexmk main_english.tex
```

也可以将辅助文件和 PDF 输出到仓库已忽略的 `build/` 目录：

```powershell
New-Item -ItemType Directory -Force build/chinese, build/english | Out-Null
latexmk -outdir=build/chinese main.tex
latexmk -outdir=build/english main_english.tex
```

中文示例使用 `biblatex`、`gb7714-2015` 和 Biber。字体、校徽、配置、示例章节、
参考文献及示例代码均保留在本目录的原有相对路径，不依赖另一个仓库。

根目录的 `sustechthesis-undergraduate.cls` 是 docstrip 生成结果，本目录的同名文件是
用于独立构建的副本。更新 `sustechthesis.dtx` 后，需要在仓库根目录重新运行
`xetex sustechthesis.ins`，并将新生成的本科类复制到本目录。
