# 📁 OpenClaw 文件上传技能

[![SkillHub](https://img.shields.io/badge/SkillHub-file--upload-blue)](https://clawhub.ai)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![OpenClaw](https://img.shields.io/badge/OpenClaw-2026.1+-purple)](https://openclaw.ai)

**通过网页上传文件到本地 OpenClaw workspace，供 AI 分析处理**

---

## ✨ 特性

- 🌐 **网页上传** - 简洁美观的 Web UI，支持拖拽上传
- 🔐 **智能认证** - 自动适配 Token/Password/无认证模式
- 🇨🇳 **中文支持** - 完美支持中文文件名
- 📂 **文件管理** - 在线查看文件列表、删除文件
- 🤖 **AI 集成** - AI 自动回答上传地址（不暴露敏感信息）
- 🔒 **本地存储** - 文件保存在你的机器上，安全可控
- 🚀 **零依赖** - 仅需 Node.js，无需额外 npm 包

---

## 📦 安装

### 方式 1: SkillHub 安装（推荐）

```bash
# 使用 SkillHub CLI 安装
skillhub install file-upload-to-local-workspace

# 或使用 openclaw 命令
openclaw skills install file-upload-to-local-workspace
```

### 方式 2: 手动安装

```bash
# 克隆到技能目录
git clone https://github.com/YOUR_USERNAME/file-upload-to-local-workspace.git \
  ~/.openclaw/workspace/skills/file-upload-to-local-workspace

# 进入目录
cd ~/.openclaw/workspace/skills/file-upload-to-local-workspace

# 运行安装脚本（Linux/macOS/WSL）
bash install.sh

# 或 PowerShell（Windows）
.\install.ps1
```

---

## 🚀 使用

### 启动服务

安装后自动启动，或手动启动：

```bash
# 手动启动
node src/upload-server.js

# 或使用 npm
npm start
```

### 访问上传页面

服务启动后，访问：

```
http://localhost:15170/?token=<your-auth-value>
```

**🔐 获取认证值：**

1. 查看 `~/.openclaw/openclaw.json`
2. 找到 `gateway.auth.token` 或 `gateway.auth.password`
3. 替换 URL 中的 `<your-auth-value>`

**💡 AI 自动回答：**

直接问 AI：
- "怎么上传文件给你？"
- "上传地址是什么？"

AI 会自动回复正确的上传地址（隐藏敏感信息）

---

## 📖 使用场景

| 场景 | 说明 |
|------|------|
| 📷 **图片上传** | 截图、照片 → AI OCR 识别、内容描述 |
| 📄 **PDF 文档** | 报告、论文 → AI 总结、提取文字 |
| 📝 **文本文件** | 日志、笔记 → AI 分析、整理 |
| 💻 **代码文件** | 源码、脚本 → AI 审查、优化建议 |
| 📊 **数据文件** | Excel、CSV → AI 分析、图表建议 |

---

## ⚙️ 配置

### 环境变量

| 变量 | 默认值 | 说明 |
|------|--------|------|
| `UPLOAD_PORT` | `15170` | 上传服务端口 |
| `WORKSPACE` | 自动检测 | OpenClaw workspace 路径 |
| `UPLOAD_MAX_SIZE` | `52428800` | 最大文件大小 (50MB) |

### 示例配置

```bash
# 自定义端口
export UPLOAD_PORT=18888
node src/upload-server.js

# 自定义 workspace
export WORKSPACE=/path/to/your/workspace
node src/upload-server.js
```

### openclaw.json 配置

```json
{
  "skills": {
    "entries": {
      "file-upload-to-local-workspace": {
        "enabled": true,
        "port": 15170,
        "maxFileSize": "50MB"
      }
    }
  }
}
```

---

## 🔐 安全说明

### 认证保护

- ✅ 自动读取 Gateway token/password
- ✅ 支持无认证降级（会提示警告）
- ✅ 认证值不在日志中明文显示

### 文件系统安全

- ✅ 独立 `uploads/` 目录
- ✅ 文件名 sanitization（防止路径遍历）
- ✅ 仅允许访问 uploads 目录

### 网络安全

- ✅ CORS 头配置
- ✅ 仅监听指定端口
- ⚠️ 建议配合防火墙使用

---

## 🛠️ 故障排查

### 无法访问上传页面

```bash
# 检查服务是否运行
ps aux | grep upload-server

# 检查端口监听
netstat -tlnp | grep 15170  # Linux
netstat -ano | findstr 15170  # Windows

# 检查防火墙
sudo iptables -L -n | grep 15170  # Linux
```

### 上传失败

```bash
# 查看日志
tail -f ~/.openclaw/workspace/upload-server.log

# 检查磁盘空间
df -h ~/.openclaw/workspace

# 检查文件权限
ls -la ~/.openclaw/workspace/uploads/
```

### 认证问题

**问题**: 提示 "Invalid authentication"

**解决**:
1. 确认 URL 中的 token/password 与配置一致
2. 检查是否有空格或特殊字符
3. 重启上传服务

**问题**: 没有配置认证

**解决**:
```bash
# 配置 token
openclaw config set gateway.auth.token $(openssl rand -hex 32)

# 重启 Gateway
openclaw gateway restart
```

---

## 📁 目录结构

```
file-upload-to-local-workspace/
├── README.md                # 本文件
├── SKILL.md                 # 技能说明（AI 可读）
├── package.json             # 技能元数据
├── install.sh               # 安装脚本 (Linux/macOS/WSL)
├── install.ps1              # 安装脚本 (Windows PowerShell)
├── uninstall.sh             # 卸载脚本
├── SECURITY-AUDIT.md        # 安全审计报告
├── src/
│   ├── upload-server.js     # 上传服务器
│   └── upload.html          # 上传页面 UI
└── docs/
    ├── AI-REPLY-GUIDE.md    # AI 回复指南
    └── AUTH-COMPATIBILITY.md # 认证兼容性文档
```

---

## 🧪 开发

```bash
# 本地测试
cd file-upload-to-local-workspace
node src/upload-server.js

# 查看日志
tail -f ~/.openclaw/workspace/upload-server.log

# 修改后重启
pkill -f upload-server.js
node src/upload-server.js &
```

---

## 📝 更新日志

### v2.1.0 (2026-03-20)
- ✨ **跨平台路径检测** - 自动识别 Windows/WSL/Linux/macOS
- 🐛 **修复 WSL 路径问题** - 正确读取 Windows 用户目录
- 📝 **完善文档** - 添加故障排查章节

### v2.0.0 (2026-03-09)
- ✨ 智能认证适配（Token/Password/无认证）
- ✨ 独立用户文件目录 `uploads/`
- ✨ Web 页面文件列表展示
- ✨ 文件删除功能
- 🎨 UI 美化
- 🔐 通过安全审计

### v1.0.0 (2026-03-09)
- 初始版本
- 支持网页上传
- 支持中文文件名

---

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

1. Fork 本仓库
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

---

## 📄 许可证

MIT License - 详见 [LICENSE](LICENSE) 文件

---

## 🔗 相关链接

- [OpenClaw 官网](https://openclaw.ai)
- [SkillHub](https://clawhub.ai)
- [OpenClaw 文档](https://docs.openclaw.ai)
- [问题反馈](https://github.com/YOUR_USERNAME/file-upload-to-local-workspace/issues)

---

**Made with ❤️ for OpenClaw Community**
