# 🚀 Zeabur 部署指南 - START HERE

歡迎！這個指南會帶你一步步完成 CrossBorder Assistant 的 Zeabur 雲部署。

---

## 📋 部署前準備清單

在開始部署前，請確保你有以下信息：

### ✅ 已完成的項目
- [x] GitHub 倉庫已創建並推送代碼
- [x] 項目結構已準備

### 需要準備的項目
- [ ] Zeabur 帳號（免費）
- [ ] Google Cloud Project 和 OAuth 2.0 認證密鑰
- [ ] PostgreSQL 數據庫（Zeabur 會提供）

---

## 第一步：創建 Zeabur 帳號

### 1. 訪問 Zeabur

打開瀏覽器訪問：
```
https://zeabur.com
```

### 2. 登入或註冊

- 點擊右上角 **"Sign In"** 或 **"Sign Up"**
- 用 GitHub 帳號登入（推薦）或郵箱註冊

### 3. 創建新項目

- 點擊 **"New Project"**
- 選擇 **"Deploy from GitHub"**
- 授權 Zeabur 訪問你的 GitHub 帳號
- 選擇 **jokent2020/crossborder-assistant** 倉庫

---

## 第二步：設置環境變量

### 在 Zeabur 部署面板中：

#### 後端環境變量

在 backend 服務中設置以下變量：

```
# 數據庫
DATABASE_URL=postgresql://user:password@host:5432/crossborder_db
DB_HOST=your_db_host
DB_PORT=5432
DB_USER=your_db_user
DB_PASSWORD=your_db_password
DB_NAME=crossborder_db

# JWT 密鑰（生成隨機字符串）
JWT_SECRET=your_super_secret_jwt_key_here_change_this

# API 端口
PORT=3000

# Google OAuth
GOOGLE_CLIENT_ID=your_google_client_id
GOOGLE_CLIENT_SECRET=your_google_client_secret

# CORS
CORS_ORIGIN=https://your-frontend-domain.zeabur.app
```

#### 前端環境變量

在 frontend 服務中設置：

```
# 後端 API
NEXT_PUBLIC_API_BASE_URL=https://your-backend-domain.zeabur.app

# Google OAuth
NEXT_PUBLIC_GOOGLE_CLIENT_ID=your_google_client_id

# 應用名稱
NEXT_PUBLIC_APP_NAME=CrossBorder Assistant
```

---

## 第三步：獲取 Google OAuth 認證密鑰

### 1. 訪問 Google Cloud Console

```
https://console.cloud.google.com
```

### 2. 創建新項目

- 點擊項目選擇器（頂部）
- 點擊 **"NEW PROJECT"**
- 輸入項目名稱：`crossborder-assistant`
- 點擊 **"CREATE"**

### 3. 啟用 Google+ API

- 在搜索框中搜索 **"Google+ API"**
- 點擊 **"Enable"**

### 4. 創建 OAuth 2.0 認證

- 左側菜單 → **"Credentials"**
- 點擊 **"Create Credentials"** → **"OAuth client ID"**
- 選擇應用類型：**"Web application"**
- 設置授權的重定向 URI：

```
http://localhost:3000/api/auth/callback/google
https://your-backend-domain.zeabur.app/api/auth/callback/google
```

- 點擊 **"CREATE"**
- 複製 **Client ID** 和 **Client Secret**

---

## 第四步：部署步驟

### 1. Zeabur 自動部署

一旦你連接了 GitHub 倉庫，Zeabur 會自動：

1. **檢測 package.json** 並識別 Node.js 項目
2. **安裝依賴** (npm install)
3. **構建應用** (npm run build)
4. **啟動服務** (npm start)

### 2. 添加 PostgreSQL 數據庫

在 Zeabur 部署面板中：

- 點擊 **"Add Service"**
- 選擇 **"PostgreSQL"**
- Zeabur 會自動為你設置並提供連接字符串

### 3. 配置構建命令

對於後端 (backend)：
```
npm install
npm run build
```

對於前端 (frontend)：
```
npm install
npm run build
```

---

## 第五步：驗證部署

### 訪問應用

部署完成後，你會看到：

```
Frontend: https://crossborder-assistant-frontend-xxxx.zeabur.app
Backend: https://crossborder-assistant-backend-xxxx.zeabur.app
```

### 測試功能

1. 打開前端 URL
2. 點擊 **"Google 登入"** 按鈕
3. 用 Google 帳號登入
4. 應該看到儀表板

---

## 🆘 常見問題

### 部署失敗？

**檢查項目**：
- [ ] GitHub 倉庫設置正確
- [ ] package.json 文件完整
- [ ] src/ 文件夾結構正確
- [ ] 環境變量正確設置

**查看日誌**：
- 在 Zeabur 部署面板中點擊 **"View Logs"**
- 尋找紅色錯誤信息

### Google 登入不工作？

檢查：
- [ ] Google OAuth 密鑰正確設置
- [ ] 重定向 URI 在 Google Cloud Console 中已授權
- [ ] NEXT_PUBLIC_GOOGLE_CLIENT_ID 在前端環境變量中設置

### 數據庫連接失敗？

檢查：
- [ ] DATABASE_URL 或 DB_HOST/DB_USER/DB_PASSWORD 正確
- [ ] PostgreSQL 服務已啟動
- [ ] 後端可以訪問數據庫

---

## 📞 需要幫助？

遇到問題？檢查：
1. Zeabur 文檔：https://zeabur.com/docs
2. GitHub Issues：https://github.com/jokent2020/crossborder-assistant/issues
3. 重新檢查環境變量和認證密鑰

---

## ✅ 部署完成清單

- [ ] 創建了 Zeabur 帳號
- [ ] 連接了 GitHub 倉庫
- [ ] 設置了所有環境變量
- [ ] 創建了 Google OAuth 認證
- [ ] PostgreSQL 數據庫已創建
- [ ] 前端和後端都成功部署
- [ ] 能夠用 Google 帳號登入
- [ ] 儀表板和功能正常工作

---

## 🎉 完成！

一旦所有步驟都完成，你就有了一個完整運行的 CrossBorder Assistant 應用！

**下一步**：
1. 邀請你的團隊成員使用應用
2. 在儀表板中創建項目和乘客信息
3. 測試 Excel 導出功能

祝你部署成功！🚀
