#!/bin/bash

set -e

echo "🎯 卫哲Skill发布脚本 v1.0"
echo "=========================="

# 检查gh是否安装
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) 未安装"
    echo "请先安装: https://cli.github.com/"
    exit 1
fi

# 检查是否登录
if ! gh auth status &> /dev/null; then
    echo "🔐 GitHub CLI 未登录"
    echo "请按提示登录GitHub账户..."
    gh auth login
fi

# 确认仓库不存在
echo "🔍 检查仓库 wjpvip-cloud/wei-zhe-skill 是否存在..."
if gh repo view wjpvip-cloud/wei-zhe-skill &> /dev/null; then
    echo "⚠️  仓库已存在，将直接推送更新"
    REPO_EXISTS=true
else
    echo "✅ 仓库不存在，将创建新仓库"
    REPO_EXISTS=false
fi

# 初始化git
echo "📁 初始化git仓库..."
git init
git add .
git commit -m "Add Wei Zhe skill v3.0: efficiency thinking + cross-border e-commerce + partner system" --quiet

# 设置远程仓库
if [ "$REPO_EXISTS" = false ]; then
    echo "🚀 创建GitHub仓库..."
    gh repo create wjpvip-cloud/wei-zhe-skill --public --source=. --remote=origin --push
    echo "✅ 仓库创建并推送成功！"
else
    echo "🔗 连接到现有仓库..."
    git remote add origin https://github.com/wjpvip-cloud/wei-zhe-skill.git 2>/dev/null || true
    git branch -M main
    echo "📤 推送更新..."
    git push -u origin main
    echo "✅ 更新推送成功！"
fi

# 输出结果
echo ""
echo "🎉 发布完成！"
echo "📦 仓库地址: https://github.com/wjpvip-cloud/wei-zhe-skill"
echo "📄 文件查看: https://github.com/wjpvip-cloud/wei-zhe-skill/blob/main/SKILL.md"
echo ""
echo "📋 安装测试命令:"
echo "   npx skills add wjpvip-cloud/wei-zhe-skill"
echo ""
echo "🔄 后续更新:"
echo "   1. 修改文件"
echo "   2. git add ."
echo "   3. git commit -m '更新说明'"
echo "   4. git push"
echo ""