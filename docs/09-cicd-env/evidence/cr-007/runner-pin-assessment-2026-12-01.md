# 評估：是否另開 SCR 將 workflow `runs-on` 從 `ubuntu-latest` pin 到 `ubuntu-26.04`

- 部門：維運部
- 日期：2026-12-01（Asia/Taipei，UTC+8）
- 性質：**只評估、不改檔**。未改 `.github/workflows/ci-devsecops.yml`、未開 SCR／CR 正文、未 push、未觸發 workflow。
- 緣由：CR-007 合併後 main push run [46582647201](https://github.com/444112029012/short-url/actions/runs/46582647201)（head `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`，2026-12-01 13:25:57 完成，Asia/Taipei，UTC+8）四個 job 的「Set up job」皆為 `Image: ubuntu-26.04`、`Version: 20261122.9.1`，Operating System 為 Ubuntu 26.04.1 LTS。L2 快取 key 前綴由預期的 `ubuntu24` 變成 `ubuntu26`（雜湊段仍為 `fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`）。workflow 現行（與 CR-007 擬議檔相同）四個 job 仍寫 `runs-on: ubuntu-latest`，本 CR 未改該行。

## 1. 官方現況（查自公開公告，2026-12-01）

- GitHub Changelog《Ubuntu 26 generally available and latest migration》（2026-09-17）：Ubuntu 26.04 runner image 已結束公開預覽、可用於正式流程（x64 與 arm64）。`ubuntu-latest` **將由 Ubuntu 24.04 遷到 Ubuntu 26.04**，逐步推出期間為 **2026-10-19 至 2026-11-19**。要用 26.04 就寫 `runs-on: ubuntu-26.04` 或 `ubuntu-26.04-arm`；若當時還不想跟，可 pin `ubuntu-24.04`。[來源](https://github.blog/changelog/2026-09-17-ubuntu-26-generally-available-and-latest-migration/)
- `actions/runner-images` 文件 PR [#15381](https://github.com/actions/runner-images/pull/15381)（合併於 2026-11-24）：把 Available Images 表的 `ubuntu-latest` 從 Ubuntu 24.04 列改掛到 Ubuntu 26.04 x64 列，以對齊預定 2026-11-19 完成的遷移。
- 該倉 README 原則：`-latest` 指向當時最新的 GA 映像；只維護同一 OS 家族最新兩個 GA 版本；舊版會再走公告與淘汰流程。label pin 的是 **OS 主版本**（例如 26.04），**不是**每週釋出的映像版號（本 run 的 `20261122.9.1` 仍會隨 GitHub 更新而浮動）。
- Ubuntu 22.04 已在淘汰期（公告開始 2026-09-17，完全不支援 2027-04-17，見 [runner-images#14254](https://github.com/actions/runner-images/issues/14254)）。**截至本評估當日，未查到 ubuntu-24.04 的正式淘汰日**；它目前仍是可選的 GA 標籤。第三方日曆不得代替官方公告。

本 repo 的實測與公告時程相符：基準 run 41777183872（2026-11-04，遷移窗開始前）是 `ubuntu-24.04`／`20261025.353.1`；PR #38 與合併後 run（2026-12-01，遷移窗結束之後）已是 `ubuntu-26.04`／`20261122.9.1`。

## 2. 影響的 job

`ci-devsecops.yml` 四處 `runs-on: ubuntu-latest`，對應四個必要檢查，**全部受影響**：

| Job（名稱不得改） | 約略行號（proposed／現 main） | 現況 |
|---|---|---|
| secrets-gitleaks | 31 | `ubuntu-latest` → 本 run 已是 ubuntu-26.04 |
| sast-gosec | 57 | 同上；另有 setup-go 快取 key |
| sca-govulncheck | 94 | 同上 |
| unit-test | 145 | 同上 |

沒有其他 workflow 在本評估範圍（origin/main 僅此一個 workflow）。不涉及 job 改名、門檻或 Go 釘版（Go 仍由 setup-go `go-version: 1.27.4` 加上 `GOTOOLCHAIN: local` 固定）。

## 3. 快取 key 變化

setup-go 的 key 形態為：

`setup-go-Linux-x64-<ubuntuNN>-go-1.27.4-<sha256(sha256(go.sum))>`

| 情境 | 預期 key 前綴 | 雜湊段（go.sum 不變時） |
|---|---|---|
| 基準 run 41777183872（ubuntu-24.04，當時 latest） | `setup-go-Linux-x64-ubuntu24-go-1.27.3-` | `fa608eb4…685b`（當時 Go 為 1.27.3） |
| CR L2 對 1.27.4 的**原文預期** | `setup-go-Linux-x64-ubuntu24-go-1.27.4-` | `fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b` |
| 本合併 run（latest 已是 26.04） | `setup-go-Linux-x64-ubuntu26-go-1.27.4-` | 同上，已核對相符 |
| 若 pin `ubuntu-26.04` | 維持 `ubuntu26`（不再因 latest 標籤而跳） | 不變則仍為該雜湊 |
| 若 pin 回 `ubuntu-24.04` | 回到 `ubuntu24`，會再一次快取未命中 | 雜湊段仍同，前綴不同 |

本合併 run 三個 Go job 皆 `Cache is not found`（前綴剛變，屬預期）；sca-govulncheck 已寫入 ubuntu26 key。之後若繼續跑在 26.04，應可命中該 key（L2 對命中與否本來就不判定）。

## 4. 利弊

### 4.1 方案 A：另開 SCR，把四處改成 `runs-on: ubuntu-26.04`（建議評估方向）

利：

- 與**此刻實際在跑的映像**一致，不是再做一次升級；PR #38 與合併 run 已在該映像上通過 L1、L3～L8（L5 57／7485／0／0，L7 181／0／0）。
- 避免下一次 `ubuntu-latest` 再遷到更新的 Ubuntu（例如未來 28.04）時，快取前綴、預裝套件、預設語言版本再次靜默改變，L2 又要事後追認。
- 與專案既有「釘版本、不靠浮動標籤」的做法一致（Go 已釘 1.27.4，actions 已釘 SHA）。
- 文件與品保 QA-CR007-2／CR L2 可在該 SCR 裡把「預期前綴」改正為 `ubuntu26`，減少基準與實機長期不一致。

弊／限制：

- 仍須走標準變更（影響 CI runner OS 標籤，應先出 SCR／CR，經安全、品保、審查，**使用者核准後**才改 workflow）。不能塞進已合併的 CR-007，也不可與 PR #37 同步混在一起。
- **不能**釘死每週映像版號；`20261122.9.1` 仍會更新。若要釘映像 digest／完整 Version，那是另一層、GitHub hosted runner 也不提供與 `runs-on` 同等的官方版號 pin，不建議在本 SCR 擴大範圍。
- 當 GitHub 日後宣布 26.04 淘汰，還要再開一次變更遷到當時的新 GA。這是 pin 的代價，可預期、可排程。
- 本 run 已通過，不代表預裝工具差異對「將來改到依賴系統套件的步驟」沒有風險；目前四 job 主要用 setup-go、自裝 gosec／govulncheck／gitleaks，對預設系統 Go／Python／Node 依賴低，風險相對小，但仍應在該 SCR 的 PR 上重跑四綠與 L1～L8。

### 4.2 方案 B：pin 回 `ubuntu-24.04`

利：快取前綴回到 L2 原文的 `ubuntu24`；24.04 目前仍是 GA。

弊：這是**環境回退**，不是維持現狀。合併後已經在 26.04 上取證通過；再退回會再一次 cache miss，也與 GitHub 建議「跟最新 GA、或以 26.04 明確測試」的方向相反。24.04 之後進入淘汰期時仍要再遷一次，等於多付一次遷移成本。**不建議**只為了讓 L2 字面回到 ubuntu24 而回退。若要改 L2 預期，應改文件與基準，而不是倒退 runner。

### 4.3 方案 C：維持 `ubuntu-latest`，不開 SCR

利：零變更、零核准成本；與現況映像暫時相同。

弊：下一次 latest 遷移無法控管時點；L2／品保基準會再次被動失效；與「CI 環境應可重現」不一致。遷移窗期間還可能出現同一天不同 run 拿到不同映像的情況（本次遷移已結束，但未來仍會再來）。

## 5. 回滾方式（若日後採用方案 A）

1. 以一般 merge 的 follow-up 變更（D-10：不 rebase、不改寫、不 force push），把四處 `runs-on` 改回 `ubuntu-latest`，或改 pin 為當時仍支援的 `ubuntu-24.04`。
2. 推送與開 PR 前須使用者在維運部聊天以原話綁定該次完整 SHA 核准。
3. 改回後四項檢查須再綠，L2 記錄新的 key 前綴；安全部、品保部對新 head 再確認。
4. 不需要、也不應用 ruleset bypass。快取會依新前綴未命中一次，可接受。

## 6. 建議

**建議另開一張標準變更（SCR，必要時再折成 CR），將四處 `runs-on` 從 `ubuntu-latest` pin 為 `ubuntu-26.04`。不要 pin 回 `ubuntu-24.04`。不要在本評估或金絲雀分支上直接改 workflow。**

建議範圍只限：

- `.github/workflows/ci-devsecops.yml` 四處 `runs-on`（job 名稱、門檻、Go 1.27.4、`GOTOOLCHAIN: local`、斷言步驟都不動）；
- 同步修正維運／品保文件裡 L2／QA-CR007-2 的預期前綴為 `ubuntu26`，並引用本合併 run 的 image `ubuntu-26.04`／`20261122.9.1` 作為新的「現況基準」（舊基準 run 41777183872 仍保留為 24.04 歷史對照）；
- 驗證計畫：PR 與合併後 run 重取 L1～L8；預期 L2 key 維持 `setup-go-Linux-x64-ubuntu26-go-1.27.4-fa608eb4…685b`（go.sum 不變時），命中情況只記錄。

時點：不阻擋 CR-007 已完成的合併取證與後續 G404 金絲雀（金絲雀仍須使用者另核准才可推分支）。建議在金絲雀刪分支之後、或與其分開的文件／CI 維護 CR 處理，避免範圍混在一起。PR #37 同步仍由研發部處理，本 SCR 不應摻入。

本檔只陳述建議，**不是核准、不是已開單**。
