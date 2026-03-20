# OpenClaw File Upload Skill - PowerShell 安装脚本
# Windows 专用

Write-Host "╔═══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     OpenClaw File Upload Skill 安装 (Windows)         ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# 检查 Node.js
Write-Host "📦 检查 Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✅ Node.js 版本：$nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ 未检测到 Node.js，请先安装 Node.js (https://nodejs.org)" -ForegroundColor Red
    exit 1
}

# 获取脚本所在目录
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$WorkspaceDir = Split-Path -Parent (Split-Path -Parent $ScriptDir)
$UploadsDir = Join-Path $WorkspaceDir "uploads"

Write-Host "📂 Workspace: $WorkspaceDir" -ForegroundColor Cyan
Write-Host "📁 上传目录：$UploadsDir" -ForegroundColor Cyan

# 创建上传目录
Write-Host ""
Write-Host "📁 创建上传目录..." -ForegroundColor Yellow
if (!(Test-Path $UploadsDir)) {
    New-Item -ItemType Directory -Path $UploadsDir -Force | Out-Null
    Write-Host "✅ 已创建：$UploadsDir" -ForegroundColor Green
} else {
    Write-Host "✅ 已存在：$UploadsDir" -ForegroundColor Green
}

# 复制服务器文件到 workspace 根目录
Write-Host ""
Write-Host "📦 复制文件到 workspace..." -ForegroundColor Yellow
$ServerSrc = Join-Path $ScriptDir "src\upload-server.js"
$ServerDest = Join-Path $WorkspaceDir "upload-server.js"

if (Test-Path $ServerSrc) {
    Copy-Item $ServerSrc $ServerDest -Force
    Write-Host "✅ 已复制：upload-server.js" -ForegroundColor Green
} else {
    Write-Host "❌ 找不到文件：$ServerSrc" -ForegroundColor Red
    exit 1
}

# 复制 HTML 页面
$HtmlSrc = Join-Path $ScriptDir "src\upload.html"
$HtmlDest = Join-Path $WorkspaceDir "upload.html"

if (Test-Path $HtmlSrc) {
    Copy-Item $HtmlSrc $HtmlDest -Force
    Write-Host "✅ 已复制：upload.html" -ForegroundColor Green
} else {
    Write-Host "⚠️  找不到文件：$HtmlSrc (可选)" -ForegroundColor Yellow
}

# 添加到 PATH (可选)
Write-Host ""
Write-Host "🔧 配置环境变量..." -ForegroundColor Yellow
$EnvScript = Join-Path $WorkspaceDir "upload-env.ps1"
@"
# OpenClaw File Upload - 环境变量配置
# 使用方法：. .\upload-env.ps1

`$env:UPLOAD_PORT = "15170"
`$env:WORKSPACE = "$WorkspaceDir"

Write-Host "✅ 环境变量已设置"
Write-Host "   UPLOAD_PORT = `$env:UPLOAD_PORT"
Write-Host "   WORKSPACE = `$env:WORKSPACE"
"@ | Out-File -FilePath $EnvScript -Encoding UTF8

Write-Host "✅ 已创建：upload-env.ps1" -ForegroundColor Green

# 创建启动脚本
Write-Host ""
Write-Host "🚀 创建启动脚本..." -ForegroundColor Yellow
$StartScript = Join-Path $WorkspaceDir "start-upload.ps1"
@"
# OpenClaw File Upload - 启动脚本

Write-Host "╔═══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     OpenClaw 文件上传服务器 v2.1                       ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# 设置环境变量
`$env:UPLOAD_PORT = "15170"
`$env:WORKSPACE = "$WorkspaceDir"

# 启动服务
Write-Host "🚀 启动上传服务..." -ForegroundColor Green
Write-Host "📁 上传页面：http://localhost:15170/" -ForegroundColor Cyan
Write-Host "📂 文件目录：$UploadsDir" -ForegroundColor Cyan
Write-Host ""
Write-Host "按 Ctrl+C 停止服务" -ForegroundColor Yellow
Write-Host ""

node "$ServerDest"
"@ | Out-File -FilePath $StartScript -Encoding UTF8

Write-Host "✅ 已创建：start-upload.ps1" -ForegroundColor Green

# 完成
Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║                  安装完成！                           ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "📖 使用说明:" -ForegroundColor Cyan
Write-Host ""
Write-Host "  1. 启动服务:" -ForegroundColor White
Write-Host "     .\start-upload.ps1" -ForegroundColor Gray
Write-Host ""
Write-Host "  2. 访问上传页面:" -ForegroundColor White
Write-Host "     http://localhost:15170/?token=<your-auth-value>" -ForegroundColor Gray
Write-Host ""
Write-Host "  3. 获取认证值:" -ForegroundColor White
Write-Host "     查看 ~/.openclaw/openclaw.json 中的 gateway.auth.token" -ForegroundColor Gray
Write-Host ""
Write-Host "💡 提示：也可以直接运行" -ForegroundColor Cyan
Write-Host "   node upload-server.js" -ForegroundColor Gray
Write-Host ""
