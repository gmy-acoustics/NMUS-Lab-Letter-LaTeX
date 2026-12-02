# 南信醫聲 · NMUS Lab 信纸 LaTeX 模板

使用 **南京信息工程大学校标与中英文校名组合** 和 **南信醫聲（NMUS Lab）标志** 设计的 A4 实验室信纸模板。

页眉左侧为校标 + 中英文校名，右侧为实验室圆标 + “南信醫聲”字标 + 英文实验室名，两侧都采用“徽标在左、文字在右”的对称结构。页脚为实验室名、学校、地址与通栏色条。

当前 `main.tex` 是一页 **中英文与符号输入测试页**，用于检查字体、标点、数学符号与排版效果。需要写信时，按下方“用于 cover letter”一节的示例替换内容即可。

- 编译引擎：**XeLaTeX**
- 版式：A4，单页
- 字体：Times New Roman + 宋体/黑体/楷体（缺失时自动回退到 TeX Live 自带的 Fandol 字体）
- 示例成品：[`main.pdf`](main.pdf)

![模板预览](preview.png)

## 快速开始

在模板文件夹中打开终端，任选一种方式：

```powershell
# 推荐：latexmk 会自动调用 XeLaTeX
latexmk main.tex

# 或者手动编译两遍
xelatex main.tex
xelatex main.tex
```

生成 `main.pdf`。第一次编译时 TikZ 页眉需要定位，请至少编译两遍。

## 文件说明

| 文件 | 说明 |
| --- | --- |
| `nmusletter.cls` | 文档类：页面尺寸、页眉页脚、字体、颜色、信件命令 |
| `main.tex` | 中英文与符号输入测试页 |
| `assets/nuist-lockup.png` | 南京信息工程大学校标 + 中英文校名（横式） |
| `assets/nmus-seal.png` | 南信醫聲圆形标志 |
| `assets/nmus-wordmark.png` | “南信醫聲”字标，用于页眉 |
| `assets/nmus-logo-vertical.png` | 完整竖式标志（标志 + 字标），可用于海报、封面等 |
| `latexmkrc` | 固定使用 XeLaTeX 的 latexmk 配置 |
| `main.pdf` | 编译好的测试页 |

## 测试页包含

- 简体中文、繁體中文、中英混排
- 英文排印：curly quotes、en/em dash、省略号、上下标、重音字母
- 中文标点、引号与括号、西文标点、ASCII 特殊字符
- 货币、箭头、版权/商标、段落标记等符号
- 希腊字母、数学关系、积分/求和、化学式与单位
- 常规、粗体、斜体、粗斜体，以及宋体/黑体/楷体

## 用于 Letter

`main.tex` 目前是测试页。需要写信时，新建 `letter.tex`，或直接把 `main.tex` 的内容替换为：

```latex
\documentclass{nmusletter}

%% 可选日期
\letterdate{3 December 2026}

\begin{document}

\opening{Dear Editor,}

We would like to submit the enclosed manuscript entitled
``Manuscript Title'' for consideration as a Regular Article in
\textit{Journal Name}.

第一段……

第二段……

\closing{With kind regards,}

\signature{%
  \vspace{8mm}%                  % 留出手写签名空间
  \textbf{First Last}, PhD\\
  Position\\
  \textit{On behalf of all authors}\\
  NUIST Nonlinear \& Medical Ultrasound Lab\\
  School of Electronics \& Information Engineering\\
  Nanjing University of Information Science \& Technology\\
  No.~219 Ningliu Road, Nanjing 210044, China\\
  Email: \href{mailto:name@nuist.edu.cn}{name@nuist.edu.cn}%
}

\end{document}
```

### 常用命令

| 命令 | 作用 |
| --- | --- |
| `\letterdate{...}` | 正文右上角日期；不写则不显示 |
| `\opening{...}` | 称呼（Dear Editor, / 尊敬的编辑：），并自动留出正文间距 |
| `\closing{...}` | 结束语（With kind regards, / 此致敬礼） |
| `\signature{...}` | 签名块，内部可用 `\\` 换行 |
| `\signatureimage[34mm]{图片路径}` | 插入手写签名图片，放在姓名前即可 |

带手写签名的写法：

```latex
\signature{%
  \signatureimage[30mm]{assets/signature.png}
  \textbf{First Last}, PhD\\
  Position\\
  ...
}
```

### 中文支持

模板已加载 `xeCJK`，正文可直接中英文混排；日期、称呼、签名都可以写中文。中文行距沿用模板的 1.05 倍行距，如写较长的中文正文，可在导言区加：

```latex
\linespread{1.15}\selectfont
```

## 自定义

### 页眉与页脚

页眉右侧的实验室标志组合、页脚文字都在 `nmusletter.cls` 中，搜索以下文字即可定位：

- `Lab lock-up` — 右侧圆标 + 字标 + 英文名组合
- `NUIST Nonlinear` — 页脚实验室名
- `No.~219 Ningliu Road` — 页脚地址

页眉默认不显示邮箱和网址；如确需添加，可在 `Lab lock-up` 的文本块中追加一行。

### 颜色

```latex
\definecolor{nmusnavy}{HTML}{143560}   % 标志深海军蓝：主分隔线、页脚色条
\definecolor{nmusblue}{HTML}{1A73CC}   % 南信蓝：细分隔线
\definecolor{nmusgray}{HTML}{5A6672}   % 辅助文字
```

### 标志尺寸

在 `nmusletter.cls` 中调整：

```latex
\newcommand{\nmus@wordmarkheight}{7.3mm}  % “南信醫聲”字标高度
\newcommand{\nmus@sealheight}{17.2mm}     % 圆形标志高度
```

校名组合的宽度在页眉节点中设置，搜索 `width=62mm`。调整时请保持原始宽高比，不要拉伸。

### 版心与页眉位置

页面由 `geometry` 设置：

```latex
left=21mm, right=21mm, top=47mm, bottom=25mm
```

页眉中的横线、标志使用相对纸张的绝对坐标（A4 专用）。若修改页边距或改为 Letter 纸张，需要同步调整 `nmus@ruleone`、`nmus@ruletwo` 以及各节点的 `yshift`。

## 标志使用说明

- `assets/` 中的文件由提供的原始标志裁切、去白边得到，保留了原始比例。
- 标志为白底 PNG，适合放在白纸上；请勿放在深色或彩色背景上。
- 请保持标志周围留白，不要拉伸、改色或重新组合。
- 标志版权归南京信息工程大学及 NMUS Lab 所有，仅用于实验室公文与学术材料。

## 常见问题

**编译报错 `This template requires XeLaTeX`**  
请用 XeLaTeX 编译，不要使用 pdfLaTeX：

```powershell
xelatex main.tex
```

**找不到 Times New Roman**  
模板会自动回退到 TeX Gyre Termes；也可以手动修改 `nmusletter.cls` 中的 `\setmainfont`。

**页眉与正文重叠**  
页眉位置是按 A4 和 `top=47mm` 调好的。如果改过 `geometry` 或纸张尺寸，请同时调整 `nmus@ruleone`、`nmus@ruletwo` 和页眉节点的纵向偏移。

**超过一页**  
完整页眉只出现在第一页，页脚色条和页码会延续到后续页。建议 cover letter 控制在一页；测试页如增加内容，可在第二页起自行添加 running header。

---

模板版本：v1.1（2026-12-03）
© Menyang Gong | Powered by Menyang Gong & GNU General Public License v2.0