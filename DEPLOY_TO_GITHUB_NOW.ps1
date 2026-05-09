# 🚀 跨境資料整合助手 - 自動推送到 GitHub
# 使用方法: powershell -ExecutionPolicy Bypass -File DEPLOY_TO_GITHUB_NOW.ps1

param(
    [string]$GitHubUsername = "jokent2020",
    [string]$RepositoryName = "crossborder-assistant"
)

# 顏色定義
function Write-Success {
    param([string]$Message)
    Write-Host "✓ $Message" -ForegroundColor Green
}

function Write-Error {
    param([string]$Message)
    Write-Host "✗ $Message" -ForegroundColor Red
}

function Write-Info {
    param([string]$Message)
    Write-Host "ℹ $Message" -ForegroundColor Cyan
}

function Write-Warning {
    param([string]$Message)
    Write-Host "⚠ $Message" -ForegroundColor Yellow
}

Clear-Host
Write-Host "╔═══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   🚀 推送代碼到 GitHub                                ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# 步驟 1: 確認 Git 已安裝
Write-Host "[步驟 1/6] 檢查 Git 環境" -ForegroundColor Yellow
Write-Host ""

try {
    $gitVersion = git --version
    Write-Success "Git 已安裝: $gitVersion"
}
catch {
    Write-Error "Git 未安裝！"
    Write-Info "請訪問 https://git-scm.com/download/win 下載安裝"
    exit 1
}
Write-Host ""

# 步驟 2: 初始化 Git 倉庫（如果還未初始化）
Write-Host "[步驟 2/6] 初始化 Git 倉庫" -ForegroundColor Yellow
Write-Host ""

if (-not (Test-Path ".git")) {
    Write-Info "初始化新的 Git 倉庫..."
    git init
    Write-Success "Git 倉庫已初始化"
}
else {
    Write-Success "Git 倉庫已存在"
}
Write-Host ""

# 步驟 3: 配置 Git 用户
Write-Host "[步驟 3/6] 配置 Git 用户信息" -ForegroundColor Yellow
Write-Host ""

git config user.name $GitHubUsername
git config user.email "jokent2020@gmail.com"
Write-Success "用户名: $GitHubUsername"
Write-Success "郵箱: jokent2020@gmail.com"
Write-Host ""

# 步驟 4: 添加所有文件
Write-Host "[步驟 4/6] 添加所有文件到 Git" -ForegroundColor Yellow
Write-Host ""

git add .
Write-Success "所有文件已添加"
Write-Host ""

# 步驟 5: 創建提交
Write-Host "[步驟 5/6] 創建初始提交" -ForegroundColor Yellow
Write-Host ""

try {
    git commit -m "Initial commit: CrossBorder Assistant full-stack application"
    Write-Success "初始提交已創建"
}
catch {
    Write-Warning "提交時出錯，可能已有提交存在"
}
Write-Host ""

# 步驟 6: 添加遠程倉庫並推送
Write-Host "[步驟 6/6] 推送代碼到 GitHub" -ForegroundColor Yellow
Write-Host ""

$remoteUrl = "https://github.com/$GitHubUsername/$RepositoryName.git"

# 移除舊的遠程倉庫（如果存在）
git remote remove origin 2>$null

# 添加新的遠程倉庫
git remote add origin $remoteUrl
Write-Info "遠程倉庫: $remoteUrl"

# 重命名分支為 main（GitHub 預設）
git branch -M main 2>$null

Write-Host ""
Write-Info "推送代碼到 GitHub..."

try {
    git push -u origin main
    Write-Success "代碼已成功推送到 GitHub！"
}
catch {
    Write-Error "推送失敗！"
    Write-Host ""
    Write-Warning "可能的原因："
    Write-Info "1. GitHub 倉庫 ($remoteUrl) 不存在"
    Write-Info "   → 請訪問 https://github.com/new 創建倉庫"
    Write-Info "2. 沒有 GitHub 認證"
    Write-Info "   → 請訪問 https://github.com/settings/tokens 創建個人訪問令牌"
    Write-Info "3. 網絡連接問題"
    Write-Info ""
    Write-Info "創建倉庫後，重新執行此腳本"
    exit 1
}

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║  ✓ GitHub 推送完成！                                  ║" -ForegroundColor Green
Write-Host "╚═══════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""

Write-Host "🎉 下一步:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. 訪問 https://github.com/$GitHubUsername/$RepositoryName"
Write-Host "2. 確認代碼已推送"
Write-Host "3. 打開 START_HERE.md"
Write-Host "4. 按照 Zeabur 部署步驟進行"
Write-Host ""

Write-Success "所有準備工作已完成！準備開始 Zeabur 部署吧！ 🚀"
Write-Host ""
