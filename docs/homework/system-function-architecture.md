# 系統功能架構圖

來源：僅依 `ymonsterb-hash/northgo-site-map` 實際實作整理（`worker.js`、靜態 HTML／JS、`d1/migrations/`、`wrangler.jsonc`、GitHub Actions）。未實作的假勤／請假／加班、官網多語、文案管理、媒體／R2、動態頁、操作紀錄、頭像等模組**不列入**。

副標說明：本圖為 **Northgo／實際實作**（非老師範例的全部模組）。

可交作業檔：

- 老師風格 SVG（主圖）：[`../../media/system-function-architecture/teacher-style.svg`](../../media/system-function-architecture/teacher-style.svg)
- PNG 預覽（若有）：[`../../media/system-function-architecture/teacher-style.png`](../../media/system-function-architecture/teacher-style.png)
- HTML 可列印版：[`northgo-architecture.html`](northgo-architecture.html)
- 使用者／角色／權限 ERD：[`user-role-permission-erd.md`](user-role-permission-erd.md)

---

## 老師風格四層圖（主圖）

圖例約定（對齊老師範例視覺）：

| 視覺 | 意義 |
| --- | --- |
| 四層由上而下 | 前端 UI → 應用服務層 → 基礎服務層 → 基礎設施 |
| 右側色標 | 前台／後台／雲端 |
| **紅框** | 權限（RBAC：`owner`／`editor`） |
| **粉紅底** | 基礎服務層共用能力 |
| 虛線紅框 | 加分項 — **本專案無**（未畫操作紀錄等） |
| 底部標語 | Cloudflare Workers × D1｜Northgo 貨運詢問與後台管理 |

```svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1120 820" role="img" aria-labelledby="title desc">
  <title id="title">系統功能架構圖 — Northgo 實際實作</title>
  <desc id="desc">四層橫向方塊圖：前端 UI、應用服務、基礎服務（粉紅）、基礎設施；右側前台／後台／雲端標籤；紅框為 RBAC 權限。僅含 northgo-site-map 實際功能。</desc>
  <defs>
    <style>
      .frame { fill: #ffffff; stroke: #1a1a1a; stroke-width: 2.5; }
      .title { font: 700 28px "Noto Sans TC", "Microsoft JhengHei", "PingFang TC", sans-serif; fill: #111; }
      .subtitle { font: 400 13px "Noto Sans TC", "Microsoft JhengHei", "PingFang TC", sans-serif; fill: #555; }
      .layer-band { fill: #fafafa; stroke: #333; stroke-width: 1.6; }
      .layer-label { font: 700 15px "Noto Sans TC", "Microsoft JhengHei", "PingFang TC", sans-serif; fill: #111; }
      .box { fill: #ffffff; stroke: #222; stroke-width: 1.5; }
      .box-pink { fill: #ffd6e0; stroke: #222; stroke-width: 1.5; }
      .box-rbac { fill: #ffffff; stroke: #d32f2f; stroke-width: 2.75; }
      .box-text { font: 600 13px "Noto Sans TC", "Microsoft JhengHei", "PingFang TC", sans-serif; fill: #111; }
      .box-sub { font: 400 11px "Noto Sans TC", "Microsoft JhengHei", "PingFang TC", sans-serif; fill: #444; }
      .side-tag { font: 700 16px "Noto Sans TC", "Microsoft JhengHei", "PingFang TC", sans-serif; fill: #fff; }
      .legend { font: 400 12px "Noto Sans TC", "Microsoft JhengHei", "PingFang TC", sans-serif; fill: #333; }
      .slogan { font: 600 14px "Noto Sans TC", "Microsoft JhengHei", "PingFang TC", sans-serif; fill: #222; }
    </style>
  </defs>

  <rect class="frame" x="16" y="16" width="1088" height="788" rx="4"/>

  <text class="title" x="560" y="58" text-anchor="middle">系統功能架構圖</text>
  <text class="subtitle" x="560" y="82" text-anchor="middle">Northgo／實際實作（非老師範例的全部模組）· ymonsterb-hash/northgo-site-map</text>

  <!-- Layer 1: 前端 UI -->
  <rect class="layer-band" x="40" y="100" width="920" height="140" rx="6"/>
  <text class="layer-label" x="56" y="128">前端 UI</text>

  <rect class="box" x="56" y="142" width="150" height="78" rx="6"/>
  <text class="box-text" x="131" y="174" text-anchor="middle">Pages 網站地圖</text>
  <text class="box-sub" x="131" y="196" text-anchor="middle">index.html</text>

  <rect class="box" x="220" y="142" width="160" height="78" rx="6"/>
  <text class="box-text" x="300" y="174" text-anchor="middle">貨運詢問表單</text>
  <text class="box-sub" x="300" y="196" text-anchor="middle">freight-logistics.html</text>

  <rect class="box" x="420" y="142" width="120" height="78" rx="6"/>
  <text class="box-text" x="480" y="174" text-anchor="middle">admin 登入</text>
  <text class="box-sub" x="480" y="196" text-anchor="middle">admin.html</text>

  <rect class="box" x="556" y="142" width="380" height="78" rx="6"/>
  <text class="box-text" x="746" y="168" text-anchor="middle">後台管理（左樹狀選單）</text>
  <text class="box-sub" x="746" y="190" text-anchor="middle">面板：詢問案件 ／ 帳號管理 ／ 選單管理</text>
  <text class="box-sub" x="746" y="208" text-anchor="middle">業務管理 · 系統設定（owner）</text>

  <!-- Layer 2: 應用服務層 -->
  <rect class="layer-band" x="40" y="256" width="920" height="140" rx="6"/>
  <text class="layer-label" x="56" y="284">應用服務層</text>

  <rect class="box" x="56" y="300" width="200" height="78" rx="6"/>
  <text class="box-text" x="156" y="332" text-anchor="middle">詢問 CRUD＋狀態</text>
  <text class="box-sub" x="156" y="354" text-anchor="middle">/api/inquiries · public</text>

  <rect class="box" x="274" y="300" width="160" height="78" rx="6"/>
  <text class="box-text" x="354" y="332" text-anchor="middle">帳號 CRUD</text>
  <text class="box-sub" x="354" y="354" text-anchor="middle">/api/users</text>

  <rect class="box" x="452" y="300" width="180" height="78" rx="6"/>
  <text class="box-text" x="542" y="332" text-anchor="middle">選單管理</text>
  <text class="box-sub" x="542" y="354" text-anchor="middle">/api/menus · /nav</text>

  <rect class="box-rbac" x="656" y="300" width="280" height="78" rx="6"/>
  <text class="box-text" x="796" y="332" text-anchor="middle">RBAC 角色權限</text>
  <text class="box-sub" x="796" y="354" text-anchor="middle">owner ／ editor</text>

  <!-- Layer 3: 基礎服務層（粉紅） -->
  <rect class="layer-band" x="40" y="412" width="920" height="140" rx="6"/>
  <text class="layer-label" x="56" y="440">基礎服務層</text>

  <rect class="box-pink" x="56" y="456" width="200" height="78" rx="6"/>
  <text class="box-text" x="156" y="488" text-anchor="middle">登入認證 · Session</text>
  <text class="box-sub" x="156" y="510" text-anchor="middle">HMAC Bearer ／ logout</text>

  <rect class="box-pink" x="274" y="456" width="180" height="78" rx="6"/>
  <text class="box-text" x="364" y="488" text-anchor="middle">密碼雜湊</text>
  <text class="box-sub" x="364" y="510" text-anchor="middle">PBKDF2</text>

  <rect class="box-pink" x="472" y="456" width="200" height="78" rx="6"/>
  <text class="box-text" x="572" y="488" text-anchor="middle">詢問表單驗證</text>
  <text class="box-sub" x="572" y="510" text-anchor="middle">必填 · Email · honeypot</text>

  <rect class="box-pink" x="690" y="456" width="246" height="78" rx="6"/>
  <text class="box-text" x="813" y="488" text-anchor="middle">靜態資源／同源 ASSETS</text>
  <text class="box-sub" x="813" y="510" text-anchor="middle">Worker ASSETS · 無 R2</text>

  <!-- Layer 4: 基礎設施 -->
  <rect class="layer-band" x="40" y="568" width="920" height="120" rx="6"/>
  <text class="layer-label" x="56" y="596">基礎設施</text>

  <rect class="box" x="56" y="612" width="260" height="60" rx="6"/>
  <text class="box-text" x="186" y="648" text-anchor="middle">Cloudflare Workers</text>

  <rect class="box" x="340" y="612" width="220" height="60" rx="6"/>
  <text class="box-text" x="450" y="648" text-anchor="middle">Cloudflare D1</text>

  <rect class="box" x="584" y="612" width="352" height="60" rx="6"/>
  <text class="box-text" x="760" y="640" text-anchor="middle">GitHub · Wrangler</text>
  <text class="box-sub" x="760" y="658" text-anchor="middle">Pages ／ Actions deploy · wrangler.jsonc</text>

  <!-- Right tags -->
  <rect x="990" y="100" width="90" height="140" rx="8" fill="#2e7d32"/>
  <text class="side-tag" x="1035" y="180" text-anchor="middle">前台</text>
  <rect x="990" y="256" width="90" height="140" rx="8" fill="#1565c0"/>
  <text class="side-tag" x="1035" y="336" text-anchor="middle">後台</text>
  <rect x="990" y="412" width="90" height="276" rx="8" fill="#6a1b9a"/>
  <text class="side-tag" x="1035" y="558" text-anchor="middle">雲端</text>

  <!-- Legend -->
  <rect x="56" y="708" width="28" height="18" rx="3" fill="#fff" stroke="#d32f2f" stroke-width="2.5"/>
  <text class="legend" x="92" y="722">紅框 = 權限控制（RBAC owner／editor）</text>
  <rect x="380" y="708" width="28" height="18" rx="3" fill="#ffd6e0" stroke="#222" stroke-width="1.2"/>
  <text class="legend" x="416" y="722">粉紅底 = 基礎服務層</text>
  <text class="legend" x="620" y="722">本圖未含虛線紅框加分項（程式碼無操作紀錄等）</text>

  <text class="slogan" x="560" y="770" text-anchor="middle">Cloudflare Workers × D1｜Northgo 貨運詢問與後台管理（僅實際實作）</text>
</svg>
```

---

## 檔名對照（作業模板 → 本 repo）

| 作業模板常見路徑 | 本 repo 實際對應 |
| --- | --- |
| `src/worker.js` | 根目錄 `worker.js` |
| `content/site.js`（或類似前台腳本） | 靜態 HTML／JS：`index.html`、`freight-logistics.html`、`admin.html`（及 `worker-public/` 同源複本）、`api-config.js` |

其餘相關：`d1/migrations/`（D1 schema）、`wrangler.jsonc`（Worker／D1／assets）、`.github/workflows/deploy-worker.yml`（部署）、GitHub Pages（前台站）。

---

## Mermaid 四層架構（輔助）

```mermaid
flowchart TB
  subgraph L1["前端 UI｜前台／後台畫面"]
    direction LR
    A1["Pages 網站地圖<br/>index.html"]
    A2["貨運詢問表單<br/>freight-logistics.html"]
    A3["admin 登入"]
    A4["後台樹狀選單<br/>詢問／帳號／選單"]
  end

  subgraph L2["應用服務層｜後台 API"]
    direction LR
    B1["詢問 CRUD＋狀態"]
    B2["帳號 CRUD"]
    B3["選單管理"]
    B4["RBAC owner／editor"]
  end

  subgraph L3["基礎服務層｜雲端共用"]
    direction LR
    C1["登入認證 · Session"]
    C2["PBKDF2 密碼雜湊"]
    C3["詢問表單驗證"]
    C4["靜態資源／ASSETS"]
  end

  subgraph L4["基礎設施｜雲端"]
    direction LR
    D1["Cloudflare Workers"]
    D2["Cloudflare D1"]
    D3["GitHub · Wrangler"]
  end

  L1 --> L2 --> L3 --> L4
```

---

## 各層說明（白話）

### 1. 前端 UI

**放什麼：**GitHub Pages 網站地圖與貨運詢問表單；`admin.html` 登入與左側樹狀選單下的詢問／帳號／選單三個面板。

**為什麼是這一層：**瀏覽器直接呈現的畫面，不負責持久化。

### 2. 應用服務層

**放什麼：**詢問 CRUD＋狀態、帳號 CRUD、選單管理、以及紅框標示的 RBAC（`owner`／`editor`）。

**為什麼是這一層：**對應業務能力，由前端呼叫後再往下用基礎服務與 D1。

### 3. 基礎服務層（粉紅）

**放什麼：**登入認證／Session（HMAC Bearer）、PBKDF2、詢問表單驗證（必填／Email／honeypot）、同源靜態 `ASSETS`（**無 R2**）。

**為什麼是這一層：**跨功能共用技術能力，不是業務名詞本身。

### 4. 基礎設施

**放什麼：**Cloudflare Workers、D1、GitHub Pages／Actions＋Wrangler（**無 R2**）。

---

## 已納入 vs 刻意省略（對照老師範例常見模組）

| 狀態 | 項目 |
| --- | --- |
| ✅ 納入 | 網站地圖、貨運詢問表單、admin 登入、後台樹狀選單三面板、詢問／帳號／選單 API、RBAC、Session、PBKDF2、表單驗證、ASSETS、Workers、D1、GitHub·Wrangler |
| ❌ 省略（程式碼不存在） | 官網多語、文案管理、媒體／R2、動態頁、操作紀錄（虛線加分）、頭像、請假／加班／出勤等 HR 模組 |

核對來源：`worker.js`（含 `ASSETS`、`PBKDF2`、HMAC session、`owner`／`editor`、詢問／帳號／選單路由）、`wrangler.jsonc`（D1＋ASSETS，無 R2 binding）、靜態 HTML、`d1/migrations/`。
