# 24 號：安全部對文件 PR #39 `secrets-gitleaks` 命中的裁定，以及三個 `.go` 證據檔改名 `.go.txt`

- **編號**：evidence 24 號（接在 23 號之後。序號是 `evidence/` 下安全部書面的流水號，與章節文件 00～39 號不同序列，引用請寫「evidence 24 號」或完整路徑）
- **性質**：安全部書面裁定（只讀審查加本機檔案處置）。本文件**不是**推送、開 PR、合併或 CI 放寬的許可。
- **出具**：安全部
- **任務來源**：2026-12-02 09:58 Grok Bot 轉述開工指示，記為 **relayed**。轉述不等於使用者本人核准；推送與合併仍須使用者本人決定。使用者已決定關閉 #39、從 main 重開分支，這是轉述內容，本號未另行核實 GitHub 上 #39 的狀態。
- **出具時間**：2026-12-02 10:05（Asia/Taipei，UTC+8，取自 `date`）。各項驗證的實際時間見附件 `01`、`02`、`03`、`04`
- **比照**：33 號（PR #30）、38 號（CR-006 M5）的縮減做法
- **本檔雜湊**：見同目錄 `SHA256SUMS`（寫入後計算；本檔不自嵌自身雜湊）。
- **h1 寫法**：本檔所有 h1 只寫前 8 碼加「…」，避免本檔自己被 generic-api-key 命中。

## 1. 發現

| 項目 | 內容 |
|---|---|
| 被擋的 check | `secrets-gitleaks`（CI 命令 `gitleaks detect --source . --verbose --exit-code 1`，gitleaks 8.21.2，fetch-depth 0，掃全部歷史） |
| 規則 | `generic-api-key`（預設規則集；repo 內沒有 `.gitleaks.toml`、也沒有 `.gitleaksignore`） |
| 位置 | `docs/06-security/evidence/cr-007-review/install/gosec-h1-verify.txt` 第 50 行 |
| 該行內容 | `dep` 行：模組 `google.golang.org/api` v0.304.0，h1 前 8 碼 `2R1dYSiI…`（完整值見本機原檔） |
| 觸發原因 | 該行模組路徑含 `api`，後面接一段高熵字串。其他 47 個 `dep` 行沒有 `api` 關鍵字，所以沒被命中。這與 33 號 §1、38 號 §1 同一型態 |
| 判定 | **誤判，不是機密**。依據見附件 `01-h1-public-compare.txt`：該行 h1 與 sum.golang.org 逐字相同，也與 securego/gosec 標籤 v2.30.0 的 go.sum 逐字相同；該檔全部 48 個 `dep` 行都與該 go.sum 一致（查無 0、不符 0）；gosec 模組本身的 h1（前 8 碼 `67aF6LHa…`）與 sum.golang.org 及 03 號 §2 釘版值一致 |
| 本機重現 | 用與 CI 相同版本的 gitleaks 8.21.2、預設規則、`detect --no-git --redact` 掃描整個 `docs/06-security/`，共 5 筆命中（見附件 `03-gitleaks-before.txt`）：1 筆是本次新命中，4 筆是 38 號已裁定、本機保存不進 repo 的 `evidence/cr-006-m5/` 檔案。維運為 #39 備好的整合工作樹（唯讀）掃出的命中只有本次這 1 筆（見附件 `03`） |

## 2. 嚴重度

**資訊（誤判）。** 沒有憑證外洩，沒有機密性影響。實際影響只有一項：`secrets-gitleaks` 是 required check，紅燈會擋住文件 PR 合併（可用性／流程）。放寬門檻的風險比這個誤判更大，所以不以放寬處理（見 §4）。

## 3. 裁定

**把 `install/gosec-h1-verify.txt` 這一個檔案留在本機，不進 repo。不遮蔽、不改寫。** 其餘檔案照常收入。

### 3.1 為什麼不遮蔽該行
- 遮蔽會改寫原始證據，原檔 sha 也跟著變。33 號 §2 已裁定不採遮蔽，理由是審查部要的是原始書面紀錄。
- `evidence/cr-007-review/SHA256SUMS`（sha256 `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5`，66 列）被 39 號 v0.4、v0.1～v0.3 快照，以及 evidence 12、13、14 號和 `09-condition-catalog.txt` 引用。遮蔽就得改這份 SUMS 的列，這些已簽核或已凍結的書面引用就全部對不上。
- 遮蔽後的檔案是衍生物，不是原始輸出，不能再當作「gosec 實際輸出」引用。

### 3.2 為什麼可以不收進 repo（L4 證據價值）
- L4 要證明的是 gosec 版本是 v2.30.0，且模組 h1 與 03 號 §2 釘版值相符。這件事的主證據是 CI 實跑的 log：四份 `sast-gosec` log（`evidence/main-90e55d61`、`pr37-158d22f1`、`canary-de0d3225`、`main-f2b13c86` 各一）都含 2 次 `gosec h1 OK`；另有 `evidence/cr-007-review-v0.2/06-gosec-h1-verify.txt`（8 行，模組 h1 與預期值逐字相同，結果 OK；本次掃描不命中）。
- 被排除的檔案是 `go version -m` 整份輸出，多出來的資訊是 gosec 二進位的 48 個相依模組 h1。這些屬於 K5「依賴只升版、沒有新增」型的輔助證據，不是 L4 的必要條件。33 號 §3 對同型檔案採同樣判斷。
- 該檔旁邊的 `gosec-h1-verify.exit`（內容為 `gosec_h1_exit=0`）、`gosec-install.txt`、`govulncheck-*` 等沒有命中，維持在 repo 內。

### 3.3 處理後能否從公開來源重新驗證：能
- 命中行：sum.golang.org/lookup/google.golang.org/api@v0.304.0，或 securego/gosec 標籤 v2.30.0 的 go.sum，兩者都可逐字比對。
- 整份 `dep` 清單：以 go1.27.4 `go install github.com/securego/gosec/v2/cmd/gosec@v2.30.0` 後 `go version -m` 取得，逐列與同一份 go.sum 比對。本次已用本機原檔做過，結果見附件 `01`。
- 本機原檔仍在，原 sha 記在 §5，要查證時可直接取用。

### 3.4 原檔保存與整合者須排除
- 原檔留在原位 `evidence/cr-007-review/install/gosec-h1-verify.txt`，位元組未動（依 38 號先例，不搬位置、SUMS 不改）。
- 整合者建新分支時必須排除它。排除清單在附件 `02-local-only-exclude-list.txt`（共 5 檔：本次 1 檔加 38 號的 4 檔，含 sha256）。
- 該檔**不得出現在新分支的任何 commit**。CI 的 gitleaks 掃全部歷史，事後再補一個刪除 commit 沒有用（38 號 §2 已記）。必須從 main 重新組 commit。
- repo 內驗證 `evidence/cr-007-review/` 要用 `sha256sum -c --ignore-missing SHA256SUMS`，缺的那 1 檔以本機原檔完整 `sha256sum -c` 為準。

## 4. 不放寬 CI 的聲明
- 不新增也不修改 `.gitleaksignore`，不加 allowlist、`gitleaks:allow` 註解、`.gitleaks.toml` 或任何規則例外。
- 不修改 `.github/workflows/`，不降低 gitleaks 版本，不改 `--exit-code`，不縮小掃描範圍。
- `secrets-gitleaks` 必須在新分支上由 CI 自己轉綠，不得靠 bypass。
- 本號沒有修改任何其他部門檔案，也沒有對 GitHub 做任何寫入。

## 5. 原檔與新檔 sha256

| 檔案 | sha256 | 說明 |
|---|---|---|
| `evidence/cr-007-review/install/gosec-h1-verify.txt`（原檔，本機保存） | `adc72e7afbb4d8d97a93293a971934fe563d1bf3efdd01ddb453cc1d82832649` | 位元組未動；列於 `evidence/cr-007-review/SHA256SUMS` 第 46 列。備份副本在安全部本機備份目錄（見 §9），與原檔 sha 相同 |
| 新檔 | **無** | 不產生新版或遮蔽版。repo 內不放此檔 |
| `evidence/cr-007-review/SHA256SUMS` | `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5` | **未改**（66 列，第 45 列為 `.exit`，第 46 列為被排除的 `.txt`） |

## 6. 引用調整清單

用 `rg` 在 `docs/06-security/` 與 `/workspace/docs-pr-cr007/`（唯讀）查 `gosec-h1-verify`、`install/`、原檔 sha 前 8 碼 `adc72e7a`、`4da75a02`，以及該 SUMS 的 sha 前 12 碼 `b15d78d4d122`。

| 引用處 | 內容 | 處理 |
|---|---|---|
| `evidence/cr-007-review/SHA256SUMS` 第 45、46 列 | 列出 `install/gosec-h1-verify.exit`、`install/gosec-h1-verify.txt` | **不改**（已被多份書面引用其 sha）。repo 內以 `--ignore-missing` 驗證，見 §3.4 |
| 39 號 v0.4（sha256 `72f1e10fe3b9376518fb9bd63c70dec4829135060c7e4b14e220b107c5902b0f`）及 v0.1～v0.3 快照 | **沒有**提到該檔的檔名或 sha；只引用該目錄的 SUMS sha（`b15d78d4…`）與 v0.2 目錄的 SUMS sha（`ca451948…`） | **不改**。這兩個 SUMS 都沒動，39 號「未改該目錄內已入列檔案、亦未改其 SHA256SUMS 或 addendum」的敘述仍然成立。repo 內缺 1 檔這件事由本號與 README 索引負責說明，不回頭改 39 號 |
| evidence 12、13、14 號、`09-condition-catalog.txt`、`03-cr-v0.1-vs-v0.2.diff` | 引用 `b15d78d4…` 或 `ca451948…` 兩個 SUMS 的 sha | **不改**（已簽核或已凍結；SUMS 沒動，引用仍然有效） |
| 03 號（現行 v0.3.13 與快照） | 沒有引用該檔 | 不改 |
| 05 號 | 沒有引用該檔 | 不改 |
| README v0.42 | 原本沒有該檔的列 | **補正**（見下）：新增本號列；說明該檔本機保存；三個目錄的 `SHA256SUMS.rename-24` 的 sha；修訂紀錄註明 |
| 維運整合工作樹 `/workspace/docs-pr-cr007/**`（唯讀，不是本部門檔案） | `copy-inventory.tsv` 第 53、54 列與其目錄的 SUMS 含該檔 | **不改**。請整合者重做清單時排除 §3.4 的 5 檔 |

README 補正內容：evidence 書面索引標題改為 11～24 號，新增 24 號列；索引加註三個 `SHA256SUMS.rename-24`；「本章狀態」加一列現況；修訂紀錄補列。補正前的 README v0.42 備份在安全部本機備份目錄（見 §9）。依使用者指示 README v0.42 尚未入庫，直接就地補正，不升版、不另存快照。

## 7. `.go` → `.go.txt` 改名對照表

改名只改檔名，位元組不變（`mv` 前後各算一次 sha，相同）。改名原因（分析）：這三個檔放在 `docs/` 下仍是 Go 套件原始檔，`gosec ./...`、`go build ./...`、`go test ./...` 會把它們納入。canary 範例含 `math/rand`，gosec 會報 G404 HIGH 而讓 `sast-gosec` 紅燈（見 `evidence/cr-007-review-v0.2/06-gosec-canary.txt`）；`method_not_allowed_test.go` 會變成多出一個測試檔，並改變 L5 的 Files／Lines。這是靜態分析，未在 CI 實跑。

| 舊名（相對 `evidence/`） | 新名 | 內容 sha256（改名前後相同） | 所屬目錄新 SUMS（addendum） | 該 addendum 的 sha256 |
|---|---|---|---|---|
| `canary-de0d3225/local-aux/canary.go` | `canary-de0d3225/local-aux/canary.go.txt` | `85a5477ceda79813088f1470727f4d1ff2fce241bc145a689892f8d4779126a4` | `canary-de0d3225/SHA256SUMS.rename-24` | `75c5b0dee9ab4c4b8234b0a647b62a7f53e106c92a627434d391df1d299386ea` |
| `cr-007-review-v0.2/canary-sample/canary.go` | `cr-007-review-v0.2/canary-sample/canary.go.txt` | `85a5477ceda79813088f1470727f4d1ff2fce241bc145a689892f8d4779126a4` | `cr-007-review-v0.2/SHA256SUMS.rename-24` | `70bd690d3ef015b41237fb0e7e85970859a49c4d315dbfedc97fb203965adc2a` |
| `pr37-158d22f1/src/method_not_allowed_test.go` | `pr37-158d22f1/src/method_not_allowed_test.go.txt` | `4c23a50fec2d2ca87d304a015fcf169087a560135e8a098e74ba799b4a1ddec2` | `pr37-158d22f1/SHA256SUMS.rename-24` | `4bec69d76ba9ca0896d5c84bc7cc0b8c2c6284cb1790d6b267e4a58a1bfd75a1` |

### 7.1 SUMS 的處理方式：新增 addendum，不替換原 SUMS
- 三個目錄的原 `SHA256SUMS`（`canary-de0d3225`：`3c124f53…`；`cr-007-review-v0.2`：`ca451948…`；`pr37-158d22f1`：`22bda2f7…`）**位元組未動**。它們的 sha 被 19、20 號、39 號 v0.4、12／13／14 號、`SHA256SUMS.addendum` 等引用；改了就要連動改一批已簽核書面。
- 每個目錄新增一個 `SHA256SUMS.rename-24`，只列改名後的新檔名與同一個 sha。格式與既有的 `SHA256SUMS.addendum` 相同：檔頭記原 SUMS 的 sha 與「未改動」，不列入原 SUMS。
- 驗證方式：`sha256sum -c --ignore-missing SHA256SUMS && sha256sum -c SHA256SUMS.rename-24`。（`cr-007-review-v0.2` 與 `pr37-158d22f1` 原有的 `SHA256SUMS.addendum` 照舊另外驗。）
- 這是以增補處理，沒有重編號，沒有改寫任何已簽核書面，所以沒有快照需要另存。

### 7.2 提到舊檔名的地方（全部不改，用本表對應）
| 位置 | 提到的舊名 | 處理 |
|---|---|---|
| `evidence/canary-de0d3225/20-security-signoff-CR-007-G404-canary.md` 第 86、237 行 | `local-aux/canary.go` | 已簽核，不改；對應見上表第 1 列 |
| `evidence/canary-de0d3225/notes/00-log-provenance.txt` 第 23 行 | `local-aux/canary.go` | 已列入 SUMS 的原始紀錄，不改 |
| `evidence/canary-de0d3225/SHA256SUMS` 第 10 列 | `local-aux/canary.go` | 原 SUMS 不改，見 §7.1 |
| `evidence/cr-007-review-v0.2/SHA256SUMS` 第 21 列 | `canary-sample/canary.go` | 同上 |
| `evidence/cr-007-review-v0.2/11-security-review-CR-007-v0.2.md` 第 223 行 | 檔案清單中的 `canary-sample` 目錄 | 目錄名不變；已簽核，不改 |
| `evidence/pr37-158d22f1/19-security-written-conclusion-PR37-sync.md` 第 85 行 | 「複本存於 `src/method_not_allowed_test.go`」 | 已簽核，不改；對應見上表第 3 列 |
| `evidence/pr37-158d22f1/SHA256SUMS` 第 30 列 | `src/method_not_allowed_test.go` | 原 SUMS 不改 |

其餘出現 `canary.go`、`method_not_allowed_test.go` 字樣的檔案（CI log、API JSON、`internal/cr007canary/canary.go` 等）指的是 repo 原始碼路徑或 CI 內路徑，不是這三個證據檔，不受影響。

## 8. 待驗項目

| # | 項目 | 狀態 |
|---|---|---|
| V1 | 新分支（從 main `f2b13c86` 重組）上 `secrets-gitleaks` 轉綠。CI 掃全部歷史，須確認被排除的 5 檔從未進過任何 commit | **CI 待驗** |
| V2 | 新分支上 `sast-gosec` 的 Summary 仍是 58／7554／0／0（只有 docs 變動，`.go.txt` 不會被掃）。若有變動須由 diff 解釋（03 號 §4.2） | **CI 待驗** |
| V3 | 整合者以 §3.4 清單排除後，對「整個將入庫的工作樹」跑 gitleaks（8.21.2、預設規則）。本號已對本機 `docs/06-security/` 做過（§9），但整合工作樹含其他部門檔案，須整合者在最終 commit 上再掃一次（含 `--log-opts` 全歷史） | 待整合者 |
| V4 | 四項 required checks 在新 PR head 上全綠；仍須使用者本人核准推送與合併 | 待使用者 |
| V5 | `evidence/main-f2b13c86/`、`pr38-97033905/` 等其他目錄是否在未來新增 `go version -m` 類輸出：入庫前先在本機跑 gitleaks（33 號 §2 末句已要求） | 持續 |

## 9. 驗證紀錄
見同目錄附件，內容由實際指令輸出整理：
- `01-h1-public-compare.txt`：h1 與公開來源比對（不含完整值）
- `02-local-only-exclude-list.txt`：本機保存、不進 repo 的 5 檔與其 sha256
- `03-gitleaks-before.txt`：處理前的掃描結果
- `04-gitleaks-after.txt`：處理後的掃描結果、各目錄 `sha256sum -c` 結果、備份位元組比對

## 修訂紀錄
| 版本 | 日期 | 負責 | 說明 |
|---|---|---|---|
| v0.1 | 2026-12-02 | 安全部 | 初版 |
