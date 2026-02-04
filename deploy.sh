#!/bin/bash

# Cursor Usage Dashboard - Quick Deploy Script
# 快速部署脚本

echo "=========================================="
echo "🚀 Cursor Usage Dashboard 部署工具"
echo "=========================================="
echo ""

# 检查是否在正确的目录
if [ ! -f "index.html" ]; then
    echo "❌ 错误: 请在项目根目录运行此脚本"
    exit 1
fi

# 检查 git 仓库
if [ ! -d ".git" ]; then
    echo "❌ 错误: 未找到 git 仓库"
    exit 1
fi

# 获取当前状态
echo "📊 检查当前状态..."
git status --short

# 询问是否继续
echo ""
read -p "是否要提交并推送更改？(y/n) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ 取消部署"
    exit 0
fi

# 询问提交信息
echo ""
read -p "请输入提交信息（直接回车使用默认信息）: " commit_msg

if [ -z "$commit_msg" ]; then
    commit_msg="Update: $(date '+%Y-%m-%d %H:%M:%S')"
fi

# 添加所有修改
echo ""
echo "📝 添加修改..."
git add .

# 提交
echo "💾 提交更改..."
git commit -m "$commit_msg"

# 检查是否有远程仓库
if ! git remote | grep -q "origin"; then
    echo ""
    echo "⚠️  未找到远程仓库"
    echo "请输入你的 GitHub 仓库地址（例如: https://github.com/username/cursor-usage-dashboard.git）："
    read repo_url
    
    if [ ! -z "$repo_url" ]; then
        git remote add origin "$repo_url"
        echo "✅ 已添加远程仓库"
    else
        echo "❌ 未提供仓库地址，取消部署"
        exit 1
    fi
fi

# 推送到 GitHub
echo ""
echo "🚀 推送到 GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✅ 部署成功！"
    echo "=========================================="
    echo ""
    echo "你的网站将在几分钟内上线："
    echo ""
    
    # 尝试获取 GitHub 用户名
    repo_url=$(git remote get-url origin 2>/dev/null)
    if [[ $repo_url =~ github.com[:/]([^/]+)/([^/.]+) ]]; then
        username="${BASH_REMATCH[1]}"
        reponame="${BASH_REMATCH[2]}"
        echo "🌐 https://${username}.github.io/${reponame}/"
    else
        echo "🌐 https://你的用户名.github.io/cursor-usage-dashboard/"
    fi
    echo ""
    echo "📝 记得在 GitHub 仓库的 Settings → Pages 中启用 GitHub Pages"
    echo ""
else
    echo ""
    echo "❌ 推送失败"
    echo "请检查："
    echo "  1. GitHub 仓库是否已创建"
    echo "  2. 是否有推送权限"
    echo "  3. 网络连接是否正常"
    echo ""
    echo "详细步骤请查看 DEPLOY.md"
fi
