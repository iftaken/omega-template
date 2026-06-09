# Omega — International Journal of Management Science LaTeX Template

[![GitHub release](https://img.shields.io/github/release/iftaken/omega-template/all.svg)](https://github.com/iftaken/omega-template/releases)
[![Compile](https://github.com/iftaken/omega-template/actions/workflows/compile.yml/badge.svg)](https://github.com/iftaken/omega-template/actions/workflows/compile.yml)

基于 Elsevier 官方 `elsarticle.cls` 的 Omega — International Journal of Management Science 期刊 LaTeX 模板。

## 关于期刊

Omega — The International Journal of Management Science 是管理科学/运筹学领域的国际顶级期刊，由 Elsevier 出版。该期刊发表关于管理科学方法论、运筹学应用、效率与生产力分析、DEA、供应链优化、决策分析等方向的高质量研究。

- **出版商**: Elsevier
- **ISSN**: 0305-0483
- **官网**: https://www.sciencedirect.com/journal/omega

## 快速开始

### 在线编译（推荐）

点击 [Use this template](https://github.com/iftaken/omega-template/generate) 创建自己的论文仓库，GitHub Actions 会自动编译并在 Releases 中发布 PDF。

### 本地编译

#### 使用 Tectonic

```bash
tectonic -X compile main.tex
```

#### 使用 latexmk

```bash
latexmk -pdf main.tex
```

#### 使用 Make

```bash
make          # 编译生成 main.pdf
make clean    # 清理中间文件
```

### Docker 编译

```bash
docker run --rm --platform linux/amd64 \
  -v $(pwd):/app \
  -v ~/.cache/paper-tectonic:/root/.cache/Tectonic \
  crpi-b75iph3qtzyryyvz.cn-hangzhou.personal.cr.aliyuncs.com/paper-prod/paper-sandbox-cli:latest \
  tectonic -X compile main.tex
```

## 文件结构

```
.
├── main.tex              # 论文主文件
├── elsarticle.cls        # Elsevier elsarticle 文档类
├── main.pdf              # 编译输出
├── references.bib        # 参考文献数据库
├── Makefile              # 编译快捷命令
├── latexmkrc             # latexmk 配置
├── init.sh               # 初始化脚本
├── .gitignore            # 排除编译产物
└── AGENTS.md             # Agent 配置
```

## elsarticle 文档类

本模板使用 Elsevier 官方 `elsarticle.cls`（版本 3.3，2020/11/20）。该文档类支持三种模式：

| 模式 | 选项 | 说明 |
|------|------|------|
| 预印本 | `preprint` | 单栏排版，适合初稿和投稿 |
| 审稿 | `review` | 双倍行距，留白充足，适合同行评审 |
| 终稿 | `final` | 双栏排版，适合出版 |

在 `main.tex` 中切换：

```latex
\documentclass[preprint,12pt,authoryear]{elsarticle}
%                           ^^^^^^^^ 切换此选项
```

## 示例内容

模板包含一篇关于「区域创新系统效率评价：共享资源网络DEA方法」的示例论文，涉及 DEA 效率评价、运营绩效、Malmquist 生产力指数等主题。

## 许可

本仓库中的 `elsarticle.cls` 遵循 LaTeX Project Public License (LPPL) 1.2 或更高版本。其余文件采用 MIT License。
