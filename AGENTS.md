# Northgo agent sync rules / 同步規則

參考：[Grok Bot 與 Grok Build 同步](https://aidc.work/blog/grok-bot-grok-build-sync)

## 唯一真實來源 / Sole source of truth

- **GitHub repo `ymonsterb-hash/northgo-site-map` 是唯一真實來源。**  
  Do not keep private-only copies in Project store, Bot chat, or local dirty clones as “newer than GitHub.”
- 作業文件、架構圖、規則都要進 repo（見 `docs/homework/`、本檔）。  
  Homework docs and architecture live in this repo, not only in Cursor Project store.

## PR 流程 / PR workflow

- 每次修改開**新分支** + **PR**，附**截圖**給 Brenda 看。  
  Every change: new branch → PR → screenshots for Brenda.
- **Brenda 明確同意後才合併。** 未同意不得 merge（含 PR #23 等）。  
  Merge only after Brenda explicitly agrees. Never merge unapproved PRs.
- 合併 `main` 會更新 GitHub Pages；合併後親自核對正式站。  
  Merging `main` deploys Pages; verify live sites after merge—don’t trust “done” alone.

## 正式站 / Production URLs

| 用途 | URL |
| --- | --- |
| GitHub Pages（前台／網站地圖） | https://ymonsterb-hash.github.io/northgo-site-map/ |
| Worker 後台 admin | https://northgo-inquiry-crud.translucent-timpani.workers.dev/admin.html |

`main` 上目前 VERSION 以 repo 根目錄 `VERSION` 為準。未合併的功能 PR（例如 admin polish）**不會**出現在 Pages。

## 長指示與固定代理 / Long briefs & fixed agent

- **很長的指示先寫成檔案**（放進 repo 或交辦附件），再交給代理；不要只塞在對話裡。  
  Put long instructions in files first, then hand them to the agent.
- **本專案固定使用同一個長期 Grok Build／Cloud Agent**，保留前後文與慣例。  
  Use the same long-lived cloud agent for this project.
- 決策與慣例寫進本 `AGENTS.md`；每次交辦重申重點。  
  Keep standing rules here; restate them on each assignment.

## 作業文件 / Homework docs in repo

- `docs/homework/northgo-architecture.html` — 系統功能架構圖（HTML）
- `docs/homework/system-function-architecture.md` — 架構說明＋SVG/PNG 連結
- `docs/homework/user-role-permission-erd.md` — 使用者／角色／權限 ERD
- `media/system-function-architecture/teacher-style.svg` / `.png` — 老師風格架構圖

## Docs-only 變更

- 純文件／`AGENTS.md` PR **不要** bump `VERSION`（除非 Brenda 另外要求）。
