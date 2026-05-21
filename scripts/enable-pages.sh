#!/bin/bash
# 启用 GitHub Pages (需要 gh CLI 或手动操作)
# 如果没有 gh CLI，手动操作：
# 1. 打开仓库 Settings > Pages
# 2. Source 选择 "GitHub Actions"
# 3. 保存

echo "请手动启用 GitHub Pages:"
echo "  1. 打开仓库 Settings > Pages"
echo "  2. Source 选择 'GitHub Actions'"
echo "  3. 保存"
echo ""
echo "或者安装 gh CLI 后运行:"
echo "  gh api repos/{owner}/{repo}/pages -X PUT -f build_type=workflow"
