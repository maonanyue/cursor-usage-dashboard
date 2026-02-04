# 🚀 GitHub Pages 部署指南

本指南将帮助你将 Cursor Usage Dashboard 部署到 GitHub Pages。

## 📋 前提条件

- ✅ GitHub 账号
- ✅ Git 已安装并配置
- ✅ 已完成本地代码提交（已完成✓）

## 🎯 部署步骤

### 步骤1: 在 GitHub 创建仓库

1. 访问 [GitHub](https://github.com)，登录你的账号
2. 点击右上角的 **"+"** → **"New repository"**
3. 填写仓库信息：
   - **Repository name**: `cursor-usage-dashboard`
   - **Description**: `📊 A static web tool for analyzing Cursor team usage data`
   - **Public/Private**: 选择 **Public**（必须是 Public 才能使用免费的 GitHub Pages）
   - **⚠️ 重要**: 不要勾选 "Add a README file"、"Add .gitignore"、"Choose a license"（我们已经有了）
4. 点击 **"Create repository"**

### 步骤2: 推送代码到 GitHub

复制 GitHub 给你的仓库地址（类似 `https://github.com/你的用户名/cursor-usage-dashboard.git`），然后在终端运行：

```bash
cd /Users/yf/Downloads/cursor-usage-dashboard

# 添加远程仓库（替换为你的仓库地址）
git remote add origin https://github.com/你的用户名/cursor-usage-dashboard.git

# 推送代码
git push -u origin main
```

如果推送成功，你会看到类似这样的输出：
```
Enumerating objects: 6, done.
Counting objects: 100% (6/6), done.
...
To https://github.com/你的用户名/cursor-usage-dashboard.git
 * [new branch]      main -> main
Branch 'main' set up to track remote branch 'main' from 'origin'.
```

### 步骤3: 启用 GitHub Pages

#### 方法A: 通过 GitHub 网页界面（推荐）

1. 访问你的仓库页面：`https://github.com/你的用户名/cursor-usage-dashboard`
2. 点击仓库顶部的 **Settings** (⚙️ 设置)
3. 在左侧菜单找到 **Pages**
4. 在 **Source** (源) 部分：
   - **Branch**: 选择 `main`
   - **Folder**: 选择 `/ (root)`
5. 点击 **Save** (保存)
6. 等待几分钟，页面会显示：
   ```
   ✅ Your site is live at https://你的用户名.github.io/cursor-usage-dashboard/
   ```

#### 方法B: 通过命令行（高级）

```bash
cd /Users/yf/Downloads/cursor-usage-dashboard

# 创建 gh-pages 分支
git checkout --orphan gh-pages
git add .
git commit -m "Deploy to GitHub Pages"
git push origin gh-pages

# 切回 main 分支
git checkout main
```

### 步骤4: 访问你的网站

部署成功后，你的网站地址为：
```
https://你的用户名.github.io/cursor-usage-dashboard/
```

例如，如果你的 GitHub 用户名是 `weizongshang`，网站地址就是：
```
https://weizongshang.github.io/cursor-usage-dashboard/
```

## 🔄 更新网站

当你修改了代码并想更新网站时：

```bash
cd /Users/yf/Downloads/cursor-usage-dashboard

# 查看修改
git status

# 添加修改
git add .

# 提交
git commit -m "Update: 描述你的修改"

# 推送到 GitHub
git push origin main
```

GitHub Pages 会自动检测到更改并重新部署（通常需要几分钟）。

## 📝 常见问题

### Q: 为什么我的网站显示 404？

**可能原因**：
1. GitHub Pages 还在部署中（等待3-5分钟）
2. 没有正确设置 GitHub Pages（检查 Settings → Pages）
3. 仓库是 Private（必须改为 Public）

**解决方案**：
- 检查 Settings → Pages 是否显示绿色的成功消息
- 确认文件名是 `index.html`（不是其他名字）
- 等待几分钟后刷新

### Q: 我想使用自定义域名怎么办？

1. 在仓库根目录创建 `CNAME` 文件，内容为你的域名：
   ```
   dashboard.yourdomain.com
   ```
2. 在你的域名 DNS 设置中添加 CNAME 记录：
   ```
   CNAME: dashboard.yourdomain.com → 你的用户名.github.io
   ```
3. 在 GitHub Settings → Pages 中设置 Custom domain

### Q: 如何查看部署状态？

访问你的仓库 → **Actions** 标签页，可以看到所有的部署记录和状态。

### Q: 推送时要求输入密码？

GitHub 不再支持密码认证，需要使用：
1. **Personal Access Token**: Settings → Developer settings → Personal access tokens → Generate new token
2. **SSH Key**: 推荐使用 SSH 方式（`git@github.com:用户名/仓库名.git`）

## 🎨 自定义配置

### 修改 README.md 中的链接

部署成功后，记得更新 README.md 中的占位符：
- 将 `你的用户名` 替换为你的 GitHub 用户名
- 将 `your-email@example.com` 替换为你的邮箱
- 将 `你的名字` 替换为你的真实名字或昵称

```bash
# 编辑 README.md
vim README.md  # 或使用其他编辑器

# 提交并推送
git add README.md
git commit -m "docs: Update README with actual GitHub username"
git push origin main
```

## 📊 监控和分析

GitHub Pages 不提供内置分析，如果你想了解访问情况：

1. **Google Analytics**: 在 `index.html` 中添加 GA 代码
2. **GitHub Insights**: Settings → Insights 查看仓库访问统计
3. **第三方工具**: 如 Plausible、Umami（隐私友好）

## 🔒 安全提示

- ✅ 不要在代码中包含任何敏感信息（API keys、密码等）
- ✅ `.gitignore` 已配置忽略 CSV 文件
- ✅ 所有数据处理都在客户端完成，不会上传到服务器

## 📚 相关资源

- [GitHub Pages 官方文档](https://docs.github.com/pages)
- [Git 使用指南](https://git-scm.com/doc)
- [Markdown 语法参考](https://www.markdownguide.org/)

## 🎉 完成！

恭喜！你的 Cursor Usage Dashboard 已经成功部署到 GitHub Pages！

现在你可以：
- 📤 分享链接给团队成员
- ⭐ 为项目添加 Star
- 🔗 在简历或作品集中展示
- 📢 在社交媒体分享

---

如有问题，请提交 Issue 或联系维护者。

**祝你使用愉快！** 🎊
