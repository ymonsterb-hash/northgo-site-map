# 使用者／角色／權限 ERD

來源：`ymonsterb-hash/northgo-site-map` D1 migrations（`0002_admin_users.sql`、`0003_admin_menus.sql`）與 Worker runtime schema。

相關：[`system-function-architecture.md`](system-function-architecture.md) · [`northgo-architecture.html`](northgo-architecture.html)

## 重點

專案**沒有**獨立的 `roles`、`permissions` 資料表。

- **使用者**：`admin_users`
- **角色**：存在 `admin_users.role` 欄位（`owner` / `editor`）
- **權限**：用 `admin_menus.roles`（逗號分隔的角色清單）決定誰看得到哪個選單／功能

## Mermaid ERD

```mermaid
erDiagram
  admin_users {
    INTEGER id PK
    TEXT username UK
    TEXT password_hash
    TEXT display_name
    TEXT role "owner 或 editor"
    INTEGER disabled "0 啟用 / 1 停用"
    TEXT created_at
    TEXT updated_at
  }

  admin_menus {
    INTEGER id PK
    INTEGER parent_id FK "可空，指到自己"
    TEXT key UK
    TEXT title
    TEXT kind "group 或 item"
    TEXT panel "對應後台面板"
    INTEGER sort_order
    TEXT roles "例如 owner,editor"
    INTEGER enabled "0 關 / 1 開"
    TEXT created_at
    TEXT updated_at
  }

  admin_menus ||--o{ admin_menus : "parent_id 父子選單"
  admin_users }o..o{ admin_menus : "role 對應 roles 字串（邏輯關聯，非 FK）"
```

## 每條線白話說明

1. **`admin_menus` → `admin_menus`（parent_id）**  
   一筆選單可以掛在另一筆下面，形成樹狀選單（例如「系統設定」底下有「使用者管理」「選單管理」）。刪掉父選單時，子選單一併刪除（`ON DELETE CASCADE`）。

2. **`admin_users.role` ↔ `admin_menus.roles`（邏輯關聯，不是外鍵）**  
   使用者身上的角色字串，會去比對選單上允許的角色清單。例如使用者是 `editor`，就只會看到 `roles` 裡有 `editor` 的選單；`owner` 專用項目（如系統設定）編輯者看不到。

## 欄位對照（白話）

| 概念 | 實際落點 | 白話 |
|------|----------|------|
| 使用者 | `admin_users` | 可登入後台的帳號 |
| 角色 | `admin_users.role` | 只有兩種：擁有者 `owner`、編輯者 `editor` |
| 權限 | `admin_menus.roles` + API 檢查 | 靠「這個選單／功能開放給哪些角色」來控管，沒有另外一張權限表 |
