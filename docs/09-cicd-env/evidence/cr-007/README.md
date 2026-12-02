---
文件：CR-007 證據目錄說明
版本：v0.1
狀態：本機待文件 PR 入庫
負責角色：維運部
最後更新：2026-12-01
專案代號：SHORTURL
---

# CR-007 證據（2026-12-01）

本目錄收進 CR-007（Go 1.27.4／`GOTOOLCHAIN: local`／SCR-053；[PR #38](https://github.com/444112029012/short-url/pull/38) 已合併）的三份取證／評估原文，以及通過大小與機密掃描後一併收入的 log。證據 md 與 log 皆從本機原檔原樣複製，未改內容，sha256 與來源一致。是否開 SCR 將 `runs-on` pin 到 `ubuntu-26.04`，尚未經使用者拍板；本目錄只收評估，不代表已開單或已改 CI。

## 1. 收進的文件

| 檔案 | 性質 | sha256 |
|---|---|---|
| [post-merge-evidence-2026-12-01.md](./post-merge-evidence-2026-12-01.md) | 合併後取證（main push run 46582647201，head `90e55d61`，四項檢查綠） | `e8474dd079d92af27eba53103081a99fbcd41c0900a70cacdca4f1c8189d557e` |
| [canary-evidence-2026-12-01.md](./canary-evidence-2026-12-01.md) | G404 金絲雀取證（workflow_dispatch run 46590628266，head `de0d3225`；sast-gosec 如預期轉紅後已刪遠端分支） | `3eaaef8891f2b05d0429d110e46c99007fbe4be6b4761fc7907a17d0c26241d7` |
| [runner-pin-assessment-2026-12-01.md](./runner-pin-assessment-2026-12-01.md) | runner pin 評估。**僅評估，是否開 SCR 尚未經使用者拍板。** | `98b21956d6874fa8a102697d7d4740254309d1493983c58d5a9802390d42c368` |

同檔的 git blob（`git hash-object`，Git blob SHA-1，**不是** sha256；兩者分開記載）：

| 檔案 | git blob |
|---|---|
| post-merge-evidence-2026-12-01.md | `fb3c2532bd03baf9444f350943f7b7608a424b5f` |
| canary-evidence-2026-12-01.md | `2057f81c41cb1d8276b3f2c821b61951b2ff1351` |
| runner-pin-assessment-2026-12-01.md | `e359492236d3bfa1a9e0bd7fab56518c28628b70` |

完整清單（含 log 與本說明）另見本套件根目錄 `GIT-BLOBS.txt`。

## 2. log 目錄（已收入）

兩份 log 目錄總大小皆遠小於約 2 MB，且以 gitleaks 8.21.2（`/workspace/tools/gitleaks/gitleaks detect --no-git`）掃描結果為 no leaks found（exit 0、報告 `[]`），因此一併收入對應子目錄。來源目錄仍留在本機，未刪。

| 子目錄 | 來源 | 大小（`du -sb`） | 檔案數 | 掃描 |
|---|---|---|---|---|
| [post-merge-logs/](./post-merge-logs/) | `/workspace/rebuild/cr-007/post-merge-logs/` | 623982 bytes（約 609 KiB；`du -sh` 為 672K） | 23 | 無機密 |
| [canary-evidence/](./canary-evidence/) | `/workspace/rebuild/cr-007/canary-evidence/` | 385624 bytes（約 377 KiB；`du -sh` 為 416K） | 15 | 無機密 |

## 3. 路徑對照（不改證據原檔）

收入後，證據 md 裡部分路徑仍指向本機原位置。原檔未改。對照如下。

| 證據檔內寫法 | 說明 | 在本目錄的對應 |
|---|---|---|
| 「同目錄 `post-merge-logs/`」（合併後取證開頭） | 相對 md 所在目錄 | 本目錄 `post-merge-logs/`，相對路徑仍然有效 |
| `/workspace/rebuild/cr-007/post-merge-logs/`（合併後取證 §5） | 本機原始 log 絕對路徑；來源仍保留、未刪 | 副本為本目錄 `post-merge-logs/` |
| `/workspace/rebuild/cr-007/canary-evidence/`（金絲雀取證 §7） | 本機原始 log 絕對路徑；來源仍保留、未刪 | 副本為本目錄 `canary-evidence/` |
| 「見 `runner-pin-assessment-2026-12-01.md`」（合併後取證 §3） | 與 md 同目錄的相對檔名 | 本目錄同名檔，相對路徑仍然有效 |
| `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.4.md`（合併後取證開頭，判準） | 本次未收入本目錄 | 仍在本機原絕對路徑，該路徑仍然有效 |
| `/workspace/ops-cr007`（金絲雀取證，工作樹） | 本次未收入本目錄 | 仍在本機原絕對路徑 |
| 原文所稱「更新後的 `SHA256SUMS`」與「同目錄 `HASHES.txt`」 | 原寫於 `/workspace/rebuild/cr-007/` 脈絡 | 本目錄以這裡的 `SHA256SUMS` 為準（見 §4） |

`post-merge-logs/HASHES.txt` 與 `canary-evidence/HASHES.txt` 是原樣複製，未改。這兩份檔內的相對路徑（例如 `./canary-local/`、`./SHA256SUMS.v0.4`、`./canary-evidence/`）是對 `/workspace/rebuild/cr-007/` 寫的，從本子目錄解開會對不到檔。不要用那兩份 HASHES 在本目錄驗證；請用本目錄 `SHA256SUMS`。

## 4. 驗證

```
cd docs/09-cicd-env/evidence/cr-007 && sha256sum -c SHA256SUMS
```

預期全部 OK、結束碼 0。`SHA256SUMS` 自身不列入（避免循環）。

## 修訂紀錄

| 版本 | 日期 | 作者 | 摘要 |
|---|---|---|---|
| v0.1 | 2026-12-01 | 維運部 | 初版：收入合併後取證、金絲雀取證、runner pin 評估（僅評估，是否開 SCR 尚未經使用者拍板）與兩份 log 目錄 |
