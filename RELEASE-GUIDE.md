# 🚀 发布到 GitHub 指南

## ✅ 已完成的准备工作

- [x] 修复跨平台路径问题
- [x] 完善 README.md 文档
- [x] 添加 LICENSE 和 .gitignore
- [x] 创建 PowerShell 安装脚本
- [x] 更新 package.json 和 clawhub.json
- [x] 初始化 git 仓库并提交

---

## 📝 发布步骤

### 方式 1: 使用 GitHub 网页（推荐）

#### 第 1 步：创建新仓库

1. 访问 https://github.com/new
2. 填写仓库信息：
   - **Repository name**: `file-upload-to-local-workspace`
   - **Description**: `Upload files to local OpenClaw workspace for AI analysis. Web UI with drag-drop, smart auth, cross-platform support.`
   - **Visibility**: Public (公开)
   - **不要** 勾选 "Add a README file"
   - **不要** 勾选 ".gitignore"
   - **不要** 勾选 "Choose a license"
3. 点击 "Create repository"

#### 第 2 步：推送代码

在仓库页面复制推送命令，然后运行：

```powershell
# 进入技能目录
cd C:\Users\LloveW\.openclaw\workspace\skills\file-upload-to-local-workspace

# 添加远程仓库 (替换 YOUR_USERNAME 为你的 GitHub 用户名)
git remote add origin https://github.com/YOUR_USERNAME/file-upload-to-local-workspace.git

# 推送代码
git branch -M main
git push -u origin main
```

---

### 方式 2: 使用 GitHub CLI

如果安装了 `gh` 命令行工具：

```powershell
# 进入技能目录
cd C:\Users\LloveW\.openclaw\workspace\skills\file-upload-to-local-workspace

# 创建仓库并推送
gh repo create file-upload-to-local-workspace --public --source=. --remote=origin --push
```

---

## 📦 发布到 SkillHub

推送到 GitHub 后，更新到 SkillHub：

```bash
# 使用 SkillHub CLI
skillhub publish ./file-upload-to-local-workspace \
  --slug file-upload-to-local-workspace \
  --name "File Upload to Local Workspace" \
  --version 2.1.0 \
  --changelog "跨平台支持、路径修复、文档完善"
```

---

## 🎉 发布后检查

### 1. 检查 GitHub 仓库

- ✅ 代码已推送
- ✅ README.md 正常显示
- ✅ LICENSE 文件存在
- ✅ .gitignore 生效

### 2. 更新相关链接

修改以下文件中的 `YOUR_USERNAME` 为你的 GitHub 用户名：

- `README.md` (3 处)
- `package.json` (repository.url)
- `clawhub.json` (repository.url)

### 3. 通知用户

在 OpenClaw 社区/Discord 发布更新公告：

```
🎉 新技能发布：File Upload to Local Workspace v2.1.0

✨ 跨平台支持 (Windows/WSL/Linux/macOS)
🔐 智能认证适配
📁 网页拖拽上传
🤖 AI 自动回复上传地址

安装命令：
skillhub install file-upload-to-local-workspace

GitHub: https://github.com/YOUR_USERNAME/file-upload-to-local-workspace
```

---

## 📋 发布清单

- [ ] 创建 GitHub 仓库
- [ ] 推送代码
- [ ] 更新仓库链接
- [ ] 发布到 SkillHub
- [ ] 社区公告
- [ ] 收集反馈

---

## 🆘 常见问题

### Q: 推送失败 "repository not found"
A: 检查仓库名是否正确，确保是公开仓库

### Q: 权限错误 "Authentication failed"
A: 使用 GitHub Personal Access Token 代替密码
   https://github.com/settings/tokens

### Q: SkillHub 发布失败
A: 检查 clawhub.json 格式，确保所有字段正确

---

**祝发布顺利！** 🎉
