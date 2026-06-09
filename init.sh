#!/bin/bash
# ============================================================
# Omega Template - 初始化脚本
# Omega — International Journal of Management Science
# Elsevier elsarticle
# ============================================================

set -e

echo "=== Omega Template 初始化 ==="
echo "期刊: Omega - International Journal of Management Science"
echo "模板: elsarticle.cls (Elsevier)"
echo ""

# 检查必要文件
echo "检查必要文件..."
if [ ! -f "elsarticle.cls" ]; then
    echo "错误: elsarticle.cls 不存在"
    exit 1
fi
echo "  ✓ elsarticle.cls"

if [ ! -f "main.tex" ]; then
    echo "错误: main.tex 不存在"
    exit 1
fi
echo "  ✓ main.tex"

if [ ! -f "references.bib" ]; then
    echo "错误: references.bib 不存在"
    exit 1
fi
echo "  ✓ references.bib"

# 创建字体目录
if [ ! -d "font" ]; then
    mkdir -p font
    echo "  ✓ 创建 font/ 目录"
fi

echo ""
echo "初始化完成。运行 'make' 编译模板。"
