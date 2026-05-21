#!/bin/bash
# GitHub 仓库初始化脚本
# 用法: bash scripts/setup-github.sh YOUR_GITHUB_TOKEN

set -e

if [ -z "$1" ]; then
    echo "用法: bash scripts/setup-github.sh YOUR_GITHUB_TOKEN"
    echo "  去 https://github.com/settings/tokens 创建一个 token (勾选 repo 权限)"
    exit 1
fi

TOKEN="$1"
USERNAME=$(curl -s -H "Authorization: token $TOKEN" https://api.github.com/user | python3 -c "import sys,json; print(json.load(sys.stdin)['login'])")
REPO_NAME="daily-signal"

echo "GitHub 用户: $USERNAME"
echo "仓库名: $REPO_NAME"

# 创建仓库
echo "创建 GitHub 仓库..."
curl -s -X POST -H "Authorization: token $TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/user/repos \
  -d "{\"name\":\"$REPO_NAME\",\"description\":\"AI-powered daily decision intelligence\",\"has_pages\":true,\"auto_init\":false}" \
  | python3 -c "import sys,json; d=json.load(sys.stdin); print(f'仓库创建: {d.get("html_url", "already exists")}')" 2>/dev/null || echo "仓库可能已存在，继续..."

# 配置 remote
cd "$(dirname "$0")/.."
git init 2>/dev/null || true
git remote remove origin 2>/dev/null || true
git remote add origin "https://$TOKEN@github.com/$USERNAME/$REPO_NAME.git"

# 首次提交
git add -A
git commit -m "init: 每日决策情报系统" 2>/dev/null || echo "无新文件需要提交"
git branch -M main
git push -u origin main

echo ""
echo "✅ 仓库已创建并推送!"
echo "📡 仓库地址: https://github.com/$USERNAME/$REPO_NAME"
echo ""
echo "接下来启用 GitHub Pages:"
echo "  1. 打开 https://github.com/$USERNAME/$REPO_NAME/settings/pages"
echo "  2. Source 选择 'GitHub Actions'"
echo "  3. 保存"
echo ""
echo "🌐 站点地址: https://$USERNAME.github.io/$REPO_NAME/"
