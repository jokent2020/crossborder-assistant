# CrossBorder Assistant

## 🌍 項目概述

CrossBorder Assistant 是一個全棧旅遊項目管理系統，專為跨境旅行規劃而設計。

**主要功能：**
- 🔐 Google OAuth 2.0 認證
- 📋 旅遊項目管理
- 👥 乘客信息管理
- 📊 Excel 數據導入/導出
- 🎨 現代化 Web 界面
- ☁️ 雲部署支持

---

## 🏗️ 技術棧

### 前端
- **React 18** - UI 框架
- **Next.js 14** - 全棧框架
- **TypeScript** - 類型安全
- **Zustand** - 狀態管理
- **Tailwind CSS** - 樣式
- **Axios** - API 客戶端

### 後端
- **Node.js** - 運行時
- **Express.js** - 服務器框架
- **TypeScript** - 類型安全
- **PostgreSQL** - 數據庫
- **JWT** - 認證
- **ExcelJS** - Excel 操作

---

## 📁 項目結構

```
crossborder-assistant/
├── apps/
│   ├── backend/              # Express.js 後端
│   │   ├── src/
│   │   │   ├── index.ts      # 主入口
│   │   │   ├── middleware/   # 中間件
│   │   │   ├── routes/       # API 路由
│   │   │   └── database/     # 數據庫配置
│   │   ├── package.json
│   │   └── tsconfig.json
│   │
│   └── frontend/              # Next.js 前端
│       ├── src/
│       │   ├── lib/          # 工具函數
│       │   ├── pages/        # 頁面組件
│       │   └── components/   # UI 組件
│       ├── package.json
│       └── next.config.js
│
├── START_HERE.md             # Zeabur 部署指南
├── docker-compose.yml        # Docker 配置
├── .env-backend-example      # 後端環境變量示例
├── .env-frontend-example     # 前端環境變量示例
├── .gitignore
└── README.md                 # 此文件

```

---

## 🚀 快速開始

### 本地開發

#### 1. 安裝依賴

**後端：**
```bash
cd apps/backend
npm install
```

**前端：**
```bash
cd apps/frontend
npm install
```

#### 2. 設置環境變量

**後端：**
```bash
cd apps/backend
cp ../../.env-backend-example .env
# 編輯 .env 文件並填入實際值
```

**前端：**
```bash
cd apps/frontend
cp ../../.env-frontend-example .env.local
# 編輯 .env.local 文件並填入實際值
```

#### 3. 啟動開發服務器

**後端（終端 1）：**
```bash
cd apps/backend
npm run dev
# 服務器運行在 http://localhost:3000
```

**前端（終端 2）：**
```bash
cd apps/frontend
npm run dev
# 應用運行在 http://localhost:3001
```

#### 4. 打開應用

訪問瀏覽器：`http://localhost:3001`

---

### Docker 本地部署

```bash
docker-compose up -d
```

應用將在以下地址可用：
- 前端：http://localhost:3001
- 後端 API：http://localhost:3000
- PostgreSQL：localhost:5432

---

## ☁️ 雲部署 (Zeabur)

詳見 **START_HERE.md** 文件

快速步驟：
1. 訪問 https://zeabur.com
2. 用 GitHub 帳號登入
3. 選擇 `jokent2020/crossborder-assistant` 倉庫
4. 設置環境變量和 Google OAuth
5. 自動部署完成！

---

## 🔐 Google OAuth 設置

### 獲取認證密鑰

1. 訪問 https://console.cloud.google.com
2. 創建新項目：`crossborder-assistant`
3. 啟用 Google+ API
4. 創建 OAuth 2.0 認證（Web application）
5. 添加授權重定向 URI：
   ```
   http://localhost:3000/api/auth/callback/google
   https://your-zeabur-domain.app/api/auth/callback/google
   ```
6. 複製 Client ID 和 Client Secret
7. 填入 `.env` 和 Zeabur 環境變量

---

## 📝 API 文檔

### 認證

**Google 登入：**
```
POST /api/auth/google
Body: { token: "google_id_token" }
```

### 項目管理

**獲取項目列表：**
```
GET /api/projects
Headers: { Authorization: "Bearer <token>" }
```

**創建新項目：**
```
POST /api/projects
Headers: { Authorization: "Bearer <token>" }
Body: { name: "...", description: "...", ... }
```

### 乘客管理

**獲取乘客列表：**
```
GET /api/passengers
Headers: { Authorization: "Bearer <token>" }
```

**導出為 Excel：**
```
GET /api/export/passengers?projectId=<id>
Headers: { Authorization: "Bearer <token>" }
```

---

## 🧪 測試

### 後端單元測試

```bash
cd apps/backend
npm run test
```

### 前端測試

```bash
cd apps/frontend
npm run test
```

---

## 📦 構建

### 後端構建

```bash
cd apps/backend
npm run build
```

輸出：`dist/` 文件夾

### 前端構建

```bash
cd apps/frontend
npm run build
```

輸出：`.next/` 文件夾

---

## 🐛 故障排除

### 數據庫連接失敗

檢查：
- PostgreSQL 是否運行
- `DATABASE_URL` 或 DB_* 環境變量是否正確
- 防火牆是否允許 5432 端口

### Google 登入失敗

檢查：
- `GOOGLE_CLIENT_ID` 和 `GOOGLE_CLIENT_SECRET` 是否正確
- 重定向 URI 是否在 Google Cloud Console 中授權
- 前端 `NEXT_PUBLIC_GOOGLE_CLIENT_ID` 是否設置

### 前端無法連接後端

檢查：
- 後端是否運行
- `NEXT_PUBLIC_API_BASE_URL` 是否正確指向後端
- CORS 設置是否允許前端域名

---

## 📞 支援

需要幫助？

1. 檢查 START_HERE.md 中的故障排除章節
2. 查看 [Zeabur 文檔](https://zeabur.com/docs)
3. 查看 [GitHub Issues](https://github.com/jokent2020/crossborder-assistant/issues)

---

## 📄 許可

本項目遵循 MIT 許可證

---

## 🎉 準備好了嗎？

1. ✅ 代碼已推送到 GitHub
2. ⏭️ 打開 **START_HERE.md** 開始 Zeabur 部署

祝你部署成功！🚀
