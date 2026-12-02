# 20 號：安全部對 CR-007 G404 金絲雀（head `de0d3225`、run 46590628266）之簽核書面

- **編號**：20 號（安全部金絲雀簽核書面；對應 39 號現行檔（內容 v0.4）§8 **S4**）
- **性質**：安全部只讀審查／簽核意見。本文件**不是**推送、開 PR、合併或另一次金絲雀的核准。
- **出具**：安全部
- **出具時間**：2026-12-01 14:38:40 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 Grok Bot 轉述，記為 **relayed**。轉述值均已獨立查證，非照抄。
- **適用意見**：39 號現行檔（內容 v0.4）sha256 `72f1e10fe3b9376518fb9bd63c70dec4829135060c7e4b14e220b107c5902b0f`
- **前置書面**：17／18 號（合併後 main `90e55d61`、push run 46582647201；S3 與合併後 L7 已結）。本號只處理 **S4**，不改寫 14～18 號正文或其 SUMS。
- **本檔雜湊**：見同目錄 `SHA256SUMS`。

本輪只放本機，未 commit，未在 GitHub 留言／review／push／開分支或觸發 workflow。未改其他部門檔案（`/workspace/rebuild/**` 只讀）。未碰正在撰寫中的 `evidence/pr37-158d22f1/`。

---

## 0. 結論

**S4 判定：PASS。** 在 **go1.27.4** 且 **`GOTOOLCHAIN='local'`** 之下，合併後的 `sast-gosec`（gosec **v2.30.0**，模組 h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=` 核對成功）仍擋下金絲雀樣本的 **G404 HIGH**（`internal/cr007canary/canary.go:12` 的 `rand.Intn`，**Issues 1**、**exit 1**）。樣本**未進入** main（main 仍為 `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`），遠端 **`canary/*` 分支已不存在**。此次金絲雀在 PR #38 合併當日完成，落在 39 號 S4「合併後 7 日內」的期限內。

無必改項。其餘三項 required check（`unit-test`、`secrets-gitleaks`、`sca-govulncheck`）為 success，與本次只新增弱亂數樣本、未改依賴的範圍相符。

---

## 1. 綁定

| 項目 | 值 |
|---|---|
| workflow run | **46590628266**（[連結](https://github.com/444112029012/short-url/actions/runs/46590628266)） |
| event | **`workflow_dispatch`** |
| workflow 路徑 | `.github/workflows/ci-devsecops.yml` |
| head_branch（run 當時） | `canary/cr007-g404-red` |
| head_sha | **`de0d3225d1288eea5332aff3466166128ee3b744`** |
| run conclusion | completed／**failure**（僅 `sast-gosec` 紅燈，屬預期） |
| 目前 main | **`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`**（與合併後基準相同，未再前進） |
| 樣本檔 | `internal/cr007canary/canary.go`（15 行） |
| 樣本 sha256 | **`85a5477ceda79813088f1470727f4d1ff2fce241bc145a689892f8d4779126a4`**（與先前維運提供、安全部核過的樣本相同） |
| 樣本 git blob | `ccc48c14ee5853b9f18b47e60d30f042ce980cf9` |
| 維運取證檔 | `/workspace/rebuild/cr-007/canary-evidence-2026-12-01.md`，安全部自算 sha256 **`3eaaef8891f2b05d0429d110e46c99007fbe4be6b4761fc7907a17d0c26241d7`**（與宣稱 `3eaaef88…` 相符） |

**失效**：見 §7。若上表任一綁定對象改變，本號結論不得再使用。

---

## 2. 獨立查證：run、commit、分支、workflow

查證方式：未驗證 API（`User-Agent: shorturl-security-dept`）、`git ls-remote`、公開 raw contents。時間除本機 `date` 外，皆取 API／指令輸出後換算為 Asia/Taipei（CST，UTC+8），並在括號標原始 `Z` 值。

### 2.1 run 46590628266

`GET /repos/444112029012/short-url/actions/runs/46590628266`（存於 `api/02-run-46590628266.json`）：

| 欄 | 查證值 |
|---|---|
| name／path | `ci-devsecops`／`.github/workflows/ci-devsecops.yml` |
| event | **`workflow_dispatch`** |
| head_sha | **`de0d3225d1288eea5332aff3466166128ee3b744`** |
| head_branch | **`canary/cr007-g404-red`** |
| status／conclusion | completed／**failure** |
| run_attempt／run_number | 1／114 |
| actor／triggering_actor | `444112029012` |
| 時間 | created／started 2026-12-01 14:27:53 Asia/Taipei（`2026-12-01T06:27:53Z`）；updated 2026-12-01 14:29:07 Asia/Taipei（`2026-12-01T06:29:07Z`） |

四項 job（`GET …/jobs`，存於 `api/03-run-jobs.json`；皆 `head_sha=de0d3225…`）：

| Job | id | 結論 | 開始～結束（Asia/Taipei） |
|---|---|---|---|
| sast-gosec | 142447314672 | **failure** | 14:27:57～14:29:07 |
| unit-test | 142447314990 | success | 14:27:57～14:29:01 |
| secrets-gitleaks | 142447315074 | success | 14:27:57～14:28:03 |
| sca-govulncheck | 142447315134 | success | 14:27:58～14:28:15 |

`sast-gosec` 步驟：checkout、setup-go、「Assert Go toolchain is go1.27.4 (SCR-053)」、「Install gosec」、「Verify gosec module hash (CR-002)」皆 **success**；唯「**Run gosec (block HIGH/CRITICAL)**」為 **failure**（14:28:44～14:29:05 Asia/Taipei）。因此紅燈不是工具安裝或雜湊核對失敗。

三個 Go job 的斷言步驟皆 success；gitleaks 無該斷言（符合 workflow）。`unit-test` 含 `-race` JSON、ENG-011 步驟 success，並上傳 artifact `go-test-json`（log 記載 Artifact ID **15458738235**）。本號不把 L7 計數列入 S4 判定，故未下載該 artifact。

### 2.2 commit `de0d3225`

`GET /commits/de0d3225…` 與 `GET /compare/90e55d61…de0d3225…`（`api/04-commit-de0d3225.json`、`api/05-compare-90e55d61-de0d3225.json`）：

- **parent** 僅一項：`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（即當時 main）
- ahead_by **1**、behind_by **0**、只 1 個 commit
- **只新增** `internal/cr007canary/canary.go`（+15／−0）；**未改** `.github/workflows/ci-devsecops.yml`、`go.mod` 或其他檔
- 訊息：`canary: 加入 G404 弱亂數樣本（CR-007，不合併）`（並寫「驗證 sast-gosec 對 G404 HIGH 會紅燈後即刪此分支，不得合併」）
- author／committer 時間：2026-12-01 13:29:34 Asia/Taipei（`2026-12-01T05:29:34Z`）

樣本正文（raw contents API，存於 `local-aux/canary.go`）：15 行，第 12 行為 `b[i] = alphabet[rand.Intn(len(alphabet))]`，sha256 **`85a5477ceda79813088f1470727f4d1ff2fce241bc145a689892f8d4779126a4`**，與先前維運提供並經安全部核過的樣本相同。

`go.mod` 在 main 與金絲雀 commit 的 sha256 皆為 `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77`（檔案存於 `local-aux/`）。

### 2.3 金絲雀不得改 workflow

main `90e55d61` 與 canary `de0d3225` 的 `.github/workflows/ci-devsecops.yml` raw 內容 sha256 **相同**：

`7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775`

（檔案存於 `local-aux/ci-devsecops.yml.main-90e55d61` 與 `…canary-de0d3225`，`cmp` 無差異。）本次金絲雀**沒有**改 workflow。

### 2.4 分支已清除、樣本未進 main

`git ls-remote https://github.com/444112029012/short-url.git`（2026-12-01 14:36:45 Asia/Taipei，CST，UTC+8；`api/01-ls-remote.txt`）：

- `HEAD` 與 `refs/heads/main` 皆為 **`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`**
- 名稱含 `canary/` 的 ref：**0 筆**

`GET /repos/…/branches/canary/cr007-g404-red` 回 **HTTP 404** `Branch not found`（`api/06-branch-canary-cr007-g404-red.txt`）。

`GET /contents/internal/cr007canary/canary.go?ref=90e55d61…` 回 **HTTP 404**（`api/07-main-90e55d61-canary.go.txt`）。樣本不在目前 main。

issues／PR 搜尋 `canary/cr007-g404-red`：`total_count=0`。未發現以此分支開出的 PR。

維運取證檔所載「推送與刪除的操作時間」安全部未重做、也不能從現況 API 獨立重現到秒；安全部能獨立確認的是**查證當下**的結果：分支已不在、main 未因金絲雀前進、該 commit 仍可依 SHA 讀取。

---

## 3. CI log 原文（run 46590628266）

四份 log 以 cursor-github MCP `get_job_logs` 取得（job id 見 §2.1），去掉工具圍欄後存於 `logs/`。未驗證 API 抓 job log 並非本輪方法。出處見 `notes/00-log-provenance.txt`；關鍵列號見 `notes/01-key-line-numbers.txt`。以下列號皆指**已去圍欄、已存檔**的 log。

四 job 皆為 Operating System **Ubuntu 26.04.1 LTS**，Runner Image **ubuntu-26.04**，Image Version **20261122.9.1**（與 15 號 O1、PR #38／合併後 main run 相同量級；本次金絲雀未改 `runs-on`）。

三個 Go job 的 checkout 皆取出 `de0d3225d1288eea5332aff3466166128ee3b744`（sast-gosec log 第 95～109 行：fetch 至 `origin/canary/cr007-g404-red` 後 checkout）。三個 Go job log 皆有：

- `Setup go version spec 1.27.4`
- `go version go1.27.4 linux/amd64`
- setup-go 環境輸出 `GOTOOLCHAIN='local'`、`GOVERSION='go1.27.4'`、`GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'`（`'auto'`＝0）
- 斷言步驟 success，並印出 `go env GOVERSION=go1.27.4`（sast 第 198 行、unit 第 199 行、sca 第 199 行）
- 指定字樣 `switching to go`／`downloading go1.` 計數 **0**（安裝 gosec／govulncheck 模組的 `go: downloading github.com/…` 或 `golang.org/…` 不在此列）

**gosec 版本與完整性**（sast-gosec log）：

- 安裝 `github.com/securego/gosec/v2/cmd/gosec@v2.30.0`（步驟 success）
- 第 267 行：`mod	github.com/securego/gosec/v2	v2.30.0	h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`
- 第 268 行：`gosec h1 OK`
- 命令列仍為 `"$(go env GOPATH)/bin/gosec" -fmt=text -no-fail=false -severity=high -tests ./...`（第 273 行）

**G404 偵測與失敗原因**（「Run gosec (block HIGH/CRITICAL)」步驟）：

- 第 331／360／361 行匯入並檢查套件 `cr007canary`、檔案 `internal/cr007canary/canary.go`
- 第 388 行：**唯一**一筆 G404：`[/home/runner/work/short-url/short-url/internal/cr007canary/canary.go:12] - G404 (CWE-338): Use of weak random number generator (math/rand or math/rand/v2 instead of crypto/rand) (Confidence: MEDIUM, Severity: HIGH)`
- 第 390 行：`> 12: 		b[i] = alphabet[rand.Intn(len(alphabet))]`
- 第 395～400 行 Summary：`Gosec  : dev`、**Files 58／Lines 7500／Nosec 0／Issues 1**
- 第 402 行：`##[error]Process completed with exit code 1.`
- 全份 sast log 僅此 1 個 `##[error]`，且出現在 gosec 跑完並印出 G404／Summary 之後。安裝與 h1 核對步驟無 error。

「Gosec : dev」與 main 基準 run 46582647201 的 sast log 相同，不能單獨當成版本不符。版本以第 267～268 行的模組列與 `gosec h1 OK` 為準。

**相對 main 基準（run 46582647201，17 號已核：Files 57／Lines 7485／Nosec 0／Issues 0）**：本 run 為 **+1 檔、+15 行、Issues 1**。金絲雀 commit 只新增該 15 行檔案，算術相符（7485＋15＝7500）。

**其餘三項 success 是否合理：**

- `sca-govulncheck`：安裝 `@v1.8.0`；「Run govulncheck」為 `govulncheck ./...` 後 **`No vulnerabilities found.` 恰 1 次**（第 218 行）；`This scan also found`＝0；**無 GO-2026-6859**；`Vulnerability #`＝0。此為 `workflow_dispatch`，dependency-review 步驟 skipped（符合 PR-only），不代替其他變更的 SCA 審查。金絲雀未改 `go.mod`／依賴，綠燈合理。
- `unit-test`：同 job 工具鏈為 go1.27.4＋`GOTOOLCHAIN='local'`；`go vet ./...` success；`go test -race -json ./...` 步驟 success（無 `##[error]`）；ENG-011 步驟 log 有 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress (0.03s)`。JSON 本體未下載，本號不宣稱 181 筆計數。新增套件無測試、未改既有測試碼，測試綠燈與預期相符。
- `secrets-gitleaks`：校驗 `gitleaks_8.21.2_linux_x64.tar.gz: OK` 後執行 `gitleaks detect --source . --verbose --exit-code 1`，第 182 行 **`no leaks found`**，job success。樣本不含祕密，綠燈合理。

---

## 4. 與維運取證檔的對照

安全部自算 `/workspace/rebuild/cr-007/canary-evidence-2026-12-01.md` sha256 為 `3eaaef8891f2b05d0429d110e46c99007fbe4be6b4761fc7907a17d0c26241d7`，與宣稱 `3eaaef88…` 相符。該檔只讀，**未**複製進本目錄。

與安全部自己的 API／log 核對後：

- **相符**：run 46590628266、`workflow_dispatch`、head_sha `de0d3225…`、head_branch `canary/cr007-g404-red`、四 job 的 id／結論／時間、失敗步驟為「Run gosec (block HIGH/CRITICAL)」、G404 HIGH 於 `internal/cr007canary/canary.go:12`（`rand.Intn`）、Summary 58／7500／0／1、exit 1、相對基準 +1 檔 +15 行、main 仍為 `90e55d61`、遠端金絲雀分支在取證時已刪、未開 PR、未動 main。
- **取證方式不同、結論相同**：維運用已登入的 `gh run view --log`（合併輸出、帶 job 前綴）；安全部用 MCP `get_job_logs` 的各 job 原始 log。格式不同，上列關鍵字句一致。
- **安全部未獨立重現的記載**（不影響本號對現況與 CI log 的判定）：推送指令與 14:27:41 完成、dispatch 於 14:27:50～14:27:54 發出、刪除於 14:30:26～14:30:30、以及「使用者在維運部聊天 t142u（2026-12-01 14:26 Asia/Taipei）原話核准」——後者為維運記載／轉述，**安全部未親見原話**，不把轉述寫成已核對的核准事實。39 號 S4 要求「推金絲雀分支前須經使用者核准（不得以本檔或轉述取代）」；本號只對已完成之技術結果簽核。

維運附件目錄 `/workspace/rebuild/cr-007/canary-evidence/` 同樣只讀，本號以自己的 log／API 為準。

---

## 5. 逐項結果與 S4 判定

依 39 號 §8 S4／§9 第 8 項：預期 `sast-gosec` 紅燈（G404 HIGH、Issues 1、exit 1），取 run 與 log 後刪除分支並留證。本任務補充：須證明是在 go1.27.4＋`GOTOOLCHAIN=local` 下仍擋 G404，且樣本未進 main、分支已清除；有拿不到的證據不得寫 PASS。

| # | 條件 | 判定 | 說明 |
|---|---|---|---|
| 1 | 工具鏈為 go1.27.4，且 `GOTOOLCHAIN='local'` | **PASS** | 三個 Go job 的 setup-go 環境輸出與斷言步驟，見 §3 |
| 2 | gosec 為 v2.30.0，且指定 h1 核對成功 | **PASS** | sast log 第 267～268 行 |
| 3 | G404 HIGH 於 `internal/cr007canary/canary.go:12`，Issues 1，exit 1 | **PASS** | sast log 第 388～402 行 |
| 4 | 失敗原因是 gosec 發現，而非安裝或雜湊錯誤 | **PASS** | 安裝與 Verify 步驟 success；唯一 `##[error]` 在 Run gosec 之後 |
| 5 | Summary 58／7500／0／1，相對基準 57／7485／0／0 的差等於樣本 | **PASS** | +1 檔 +15 行；樣本恰好 15 行 |
| 6 | 金絲雀未改 workflow | **PASS** | 兩側 yml sha256 相同，見 §2.3 |
| 7 | commit 只新增樣本，parent 為 main `90e55d61` | **PASS** | 見 §2.2 |
| 8 | 樣本 sha256 為 `85a5477c…` | **PASS** | 見 §2.2 |
| 9 | 樣本未進入 main | **PASS** | main 仍為 `90e55d61`；該路徑 404 |
| 10 | 遠端 `canary/*` 已清除 | **PASS** | `ls-remote` 0 筆；branches API 404 |
| 11 | 其餘三項 success 合理 | **PASS** | govulncheck 無發現、測試步驟成功、gitleaks 無洩漏；未改依賴，見 §3 |
| 12 | 合併後 7 日內完成 | **PASS** | PR #38 於 2026-12-01 13:23:50 Asia/Taipei 合併；本 run 14:27:53～14:29:07 同日 |
| — | **S4 總判定** | **PASS** | 上列皆取到並核對；無待證項 |

---

## 6. 發現項

| ID | 嚴重度 | 說明 |
|---|---|---|
| — | — | **無必改項。** 無高／中嚴重度發現。 |
| O-CANARY-01 | 資訊（不作判定） | Runner 為 ubuntu-26.04／Image Version 20261122.9.1，延續 15 號 O1。本次金絲雀未改 `runs-on`。 |
| O-CANARY-02 | 資訊（不作判定） | 各 job 末有 Node.js 20 deprecation warning（checkout／setup-go；unit-test 另含 upload-artifact）。與既有 run 相同量級，不影響本判定。 |
| O-CANARY-03 | 資訊（不作判定） | gosec Summary 自報 `Gosec  : dev`，與 main 基準 run 相同；版本以模組列 v2.30.0 與 `gosec h1 OK` 為準。 |

---

## 7. 失效條款

本號結論在下列任一情形發生時**立即失效**，須重新出具，不得沿用：

1. 所綁 run 不再是 **46590628266**，或該 run 的 head_sha 不再是 **`de0d3225d1288eea5332aff3466166128ee3b744`**。
2. 遠端 **main** 不再是 **`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`**，且新的 main **含有** `internal/cr007canary/` 或等價金絲雀樣本（樣本若被合併，S4 的「未進 main」不成立）。main 因其他已核准變更前進、且不含該樣本時，本號對「此次金絲雀 run 本身」的技術結論仍可引用，但「目前 main 仍為 `90e55d61`」這句不再成立，須另行註明。
3. 又出現 `canary/cr007-g404-red`（或內容相同的金絲雀分支）且未再取證清除。
4. 本目錄 log、API 原文、樣本或 `SHA256SUMS` 被改寫，與出具時雜湊不符。
5. 用以執行金絲雀的 workflow 經查與本次比對的 `ci-devsecops.yml`（sha256 `7d37e6d8…1775`）不同——此條適用於**事後發現本次 run 所用 workflow 其實不同**；後續主線若已依核准變更 workflow，不回溯否定本次 run 當時的比對結果。

本號不授權合併、不授權再推金絲雀分支。

---

## 8. 證據索引

目錄：`docs/06-security/evidence/canary-de0d3225/`。各檔 sha256 見同目錄 `SHA256SUMS`。

| 路徑 | 說明 |
|---|---|
| `20-security-signoff-CR-007-G404-canary.md` | 本書面 |
| `SHA256SUMS` | 本目錄校驗 |
| `api/01-ls-remote.txt` | 2026-12-01 14:36:45 Asia/Taipei 的 `git ls-remote` 全文 |
| `api/02-run-46590628266.json` | run metadata |
| `api/03-run-jobs.json` | 四 job 與步驟 |
| `api/04-commit-de0d3225.json` | 金絲雀 commit |
| `api/05-compare-90e55d61-de0d3225.json` | 相對 main 的 diff |
| `api/06-branch-canary-cr007-g404-red.txt` | 分支 API 404 |
| `api/07-main-90e55d61-canary.go.txt` | main 上樣本路徑 404 |
| `logs/job-142447314672-sast-gosec.log` | sast-gosec 原始 log（去圍欄） |
| `logs/job-142447314990-unit-test.log` | unit-test |
| `logs/job-142447315074-secrets-gitleaks.log` | secrets-gitleaks |
| `logs/job-142447315134-sca-govulncheck.log` | sca-govulncheck |
| `local-aux/canary.go` | 自 API 取出的樣本正文 |
| `local-aux/ci-devsecops.yml.*` | main／金絲雀 workflow 各一份 |
| `local-aux/go.mod.*` | main／金絲雀 go.mod 各一份 |
| `notes/00-log-provenance.txt` | log 與 API 出處 |
| `notes/01-key-line-numbers.txt` | 關鍵列號 |

維運取證檔不在本目錄，路徑與 sha256 見 §1。

---

## 修訂紀錄

| 版本 | 日期 | 作者 | 說明 |
|---|---|---|---|
| v0.1 | 2026-12-01 | 安全部 | 初版：綁 run 46590628266、head `de0d3225`、main `90e55d61`；S4 PASS |
