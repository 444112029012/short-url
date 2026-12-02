---
文件：CR-007（升 Go 1.27.4；GO-2026-6859／CVE-2026-97054，併 SCR-053）安全評估意見
版本：v0.1
狀態：草稿（待維運部提出 CR-007 草稿後，依 §10 逐項核對；合併由使用者決定）
負責角色：安全部
專案代號：SHORTURL
對應 CR：CR-007（範圍：Go 1.27.3→1.27.4，修 GO-2026-6859／CVE-2026-97054，併 SCR-053；由維運部起草）
綁定：PR #37 head `80bac18a9ce721cc6303194bbbd0e7a3b90adebe`；main `00fedc2d131b58e23961df6f410776fc39dd280f`；CI run 44481880764（head 即上列 PR #37 head）
依據：03 號 §2／§4／§5／§6；05 號（殘餘風險接受規則）；35 號（CR-006 先例與 SCR-053）；變更管理（標準／緊急變更定義）；decision-log D-10、D-25（以 repo main `00fedc2d` 上文本為準）
證據：`docs/06-security/evidence/go-2026-6859/`，SHA256SUMS sha256 `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f`（66 列；安全部 2026-11-19 15:57:22（UTC+8，取自 `date`）執行 `sha256sum -c` 全部 OK）
撰寫時間：v0.1 開始於 2026-11-19 16:03:29（UTC+8，取自 `date`），完成時間以檔案 mtime 為準。CR 編號登記為 CR-007 的註記時間為 2026-11-19 16:07:36（UTC+8，取自 `date`）；來源為 Grok Bot 轉述
---

# CR-007 安全評估意見

## 1. 結論

**同意開 CR-007（附條件，見 §8）。** CR-007 範圍為：Go 1.27.3→1.27.4，修 GO-2026-6859／CVE-2026-97054，併 SCR-053。本檔為草稿，效力不及於尚未見到的 CR-007 正文；維運部提出草稿後，須依 §10 逐項核對，安全部再出具綁定該草稿與 PR head 的確認。

- **風險等級：低**（理由見 §5）。不需走 D-06 風險接受。
- **變更類型：標準變更**（03 號 §2；比照 CR-006）。**不是緊急變更。**
- **不建議**在 `sca-govulncheck` 紅燈下合併任何進 main 的 PR，包括 PR #37。紅燈合併必須使用者書面拍板並走 03 號 §6，本意見不建議。
- 使用者決定（**Grok Bot 轉述** t432s1679，2026-11-19 16:01 台北時間；安全部未自行取得原話）見 §7。本檔據此起草條件，不把轉述寫成安全部已取得的核准。

## 2. 背景與綁定

PR #37（test: 新增 UT-HR-405-ALLOW；只改測試）在推送 `80bac18a9ce721cc6303194bbbd0e7a3b90adebe` 後，run 44481880764 的 `sca-govulncheck` 轉紅：GO-2026-6859（stdlib `net/http`，Found in go1.27.3、Fixed in go1.27.4）。此項與 PR #37 的測試改動無關；main `00fedc2d131b58e23961df6f410776fc39dd280f` 在同一工具鏈下同樣受影響。

本意見綁定下列對象（head 一變，與該 head 有關的 CI 結論即須重核）：

| 項目 | 值 |
|---|---|
| PR #37 head | `80bac18a9ce721cc6303194bbbd0e7a3b90adebe` |
| 現行 main | `00fedc2d131b58e23961df6f410776fc39dd280f`（2026-11-04 13:06:16，Asia/Taipei，UTC+8；git `%ci`） |
| PR #37 相對 main 的差異 | 只改 `internal/httpapi/method_not_allowed_test.go`（+69） |
| CI run | 44481880764（pull_request，head 即上列 sha；conclusion failure） |
| run 時間 | 建立 2026-11-19 15:44:01、完成 15:45:51（Asia/Taipei，UTC+8；API `created_at`／`updated_at` 由 Z 換算） |
| `sca-govulncheck` | job 135415843027 **failure**（步驟「Run govulncheck」failure） |
| `secrets-gitleaks` | job 135415842898 **success** |
| `sast-gosec` | job 135415842680 **success** |
| `unit-test` | job 135415842945 **success** |
| job log | 未登入 API 回 403，完整 CI log 無法取得；本機以 govulncheck v1.8.0（與 CI 釘版相同）重現，見 §3、§12 |
| main 最近一次 ci-devsecops 綠燈 | run 41777183872（push，head `00fedc2d`，四項 success），完成於 2026-11-04 13:08:38（Asia/Taipei，UTC+8） |

公告日（2026-11-10 釋出 go1.27.4；條目 published 2026-11-11 10:51:11，Asia/Taipei，UTC+8）晚於上述 main 綠燈，故轉紅是新公告後的掃描結果，不是 PR #37 引入的。

## 3. 漏洞事實（查證所得）

以下皆為公開條目與本機核對，不是推論。

| 項目 | 內容 | 來源 |
|---|---|---|
| ID | GO-2026-6859 | https://vuln.go.dev/ID/GO-2026-6859.json ；https://pkg.go.dev/vuln/GO-2026-6859 |
| 官方別名 | CVE-2026-97054。官方 JSON／OSV **未列** GHSA | 同上；api.osv.dev/v1/vulns/GO-2026-6859 |
| 摘要 | HTTP/1 server crash due to MaxBytesReader header race in net/http | 官方 details：HTTP/1 伺服器在 `MaxBytesReader` 超限時，未同步設定 `Connection: close`，若 handler 並行讀取 body 與寫入回應標頭，可能 runtime panic |
| 影響版本 | `< 1.26.11`，以及 `>= 1.27.0-0` 且 `< 1.27.4` | 官方 ranges |
| 修正版本 | 1.26.11、1.27.4 | 同上 |
| 受影響套件 | 標準庫 `net/http`（條目列出大批符號，含 `ListenAndServe`、`Header.*`、`body.Read` 等）。這是官方可達符號清單，不表示每一個符號都等於可利用 | 官方 ecosystem_specific.imports |
| 發布 | 2026-11-11 10:51:11（Asia/Taipei，UTC+8；`published` 2026-11-11T02:51:11Z） | vuln.go.dev / OSV |
| 官方 CVSS | **沒有。** Go vuln DB 與 OSV 均未給 CVSS 或嚴重度欄位 | 官方 JSON。不得把次要來源寫成官方評等 |
| NVD | CVE-2026-97054；`vulnStatus`＝Awaiting Analysis。次要來源 CISA-ADP（source UUID `134c704f-9b21-4f2e-91b3-4a467353bcc0`）CVSS 3.1 **5.9 Medium**，向量 `CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H` | NVD API 2.0 |
| GHSA | `GHSA-rg98-f588-44xg`，severity medium、同一向量 5.9；`type`＝unreviewed，`github_reviewed_at`＝null。**不是**官方別名 | GitHub Advisory API |
| go1.27.4 | 已釋出，且為安全修補版。`go.dev/doc/devel/release`：released 2026-11-10，含 `net/http` 等安全修正。golang-announce：`[security] Go 1.27.4 and Go 1.26.11 are released`，共 12 項安全修正（本條為 CVE-2026-97054；其餘多為 cmd/go／cgo 建置期問題，CVE-2026-97033～97043） | go.dev；groups.google.com/g/golang-announce/c/iY8TY0wWgbM |
| 發行檔 | go1.27.4 在 `go.dev/dl/?mode=json` 為 stable。linux/amd64 archive sha256 `7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840`，本機下載核對相符 | evidence `07-`、`10-` |

本機在 PR #37 head 與 main 上，以 **go1.27.3**、govulncheck **v1.8.0**（與 CI 釘版相同）、`GOTOOLCHAIN=local` 執行 `govulncheck ./...`，兩者皆 **exit 3**，唯一發現為 GO-2026-6859（Found in `net/http@go1.27.3`，Fixed in `net/http@go1.27.4`）。兩份 default 輸出逐字相同。以 **go1.27.4** 同一工具、同一棵 main 樹（未改 go.mod）再跑，**exit 0**（`No vulnerabilities found.`）。`go build ./...`、`go vet ./...`、`go test -count=1 ./...` 與 `CGO_ENABLED=1 go test -race -count=1 ./...` 皆 exit 0。二進位 `go version -m` 顯示 go1.27.4。

## 4. 可利用性分析

### 4.1 查證所得

- 官方描述的前提是：HTTP/1 伺服器**使用** `MaxBytesReader` 或 `MaxBytesHandler`，且 handler **並行**讀取 request body 與寫入回應標頭，才可能 panic。影響面就條目本身是可用性（行程崩潰），不是機密性或完整性。
- 本專案 `decodeCreate` 使用 `io.ReadAll(io.LimitReader(body, maxCreateBody+1))`（上限 32768）。Go 原始碼與測試中**沒有** `http.MaxBytesReader`／`MaxBytesHandler`。這是 DR-G4-01／C2 已接受的作法，文件寫明未改用 `MaxBytesReader`。
- 未 import `github.com/go-chi/chi/v5/middleware`。chi v5.4.0 的 `middleware/request_size.go` 雖使用 `MaxBytesReader`，但不在本專案呼叫路徑。
- 應用 handler 為同步：先讀／解碼或查詢，再組 `response`，最後才 `write()` 寫標頭與本文。沒有在寫標頭的同時另開 goroutine 讀 body。
- 伺服器為 `ListenAndServe`（行程內無 TLS），有 ReadHeaderTimeout 5s、ReadTimeout／WriteTimeout 15s、IdleTimeout 60s、MaxHeaderBytes 16 KiB。預設 `HTTP_ADDR=127.0.0.1:8080`。repo 內無 Dockerfile。G5 託管方式尚未選定；production 設計為對外可造訪、TLS 在邊緣終止。
- 標準庫僅在 `OPTIONS *` 的 `globalOptionsHandler` 自動使用 `MaxBytesReader`（4 KiB），不是本專案路由。
- govulncheck verbose 的 `#17`（`decodeCreate` → `io.ReadAll` → `LimitedReader.Read` → `maxBytesReader.Read`）是把 `r.Body`（`io.ReadCloser`）的介面可能實作都算進去。這證明掃描器判「可達」，**不能**解讀成應用程式已包裝 `MaxBytesReader`。

### 4.2 推論

在本專案現有程式與預設部署下，官方前提的「使用 MaxBytesReader／Handler」與「並行讀 body／寫標頭」都不成立，故**實際可利用性低**。若假設能觸發，無需認證，後果為行程 panic（可用性），與 CISA-ADP 向量中的 C:N／I:N／A:H 相符；這是對條目的解讀，不是已重現的攻擊。

其餘 11 項 go1.27.4 安全修正多屬建置惡意 cgo 套件的路徑。本應用正式碼使用 modernc sqlite，關聯較低，但仍構成升級工具鏈的附加理由（推論）。

## 5. 風險評等

**本專案情境風險：低。**

理由（查證與推論分開）：官方條目沒有 CVSS；次要來源評為 Medium（5.9）且攻擊複雜度為高。本專案應用路徑不滿足官方利用前提（§4.1），故情境評等低於一般 Medium（推論，比照 35 號對 GO-2026-6809 的「情境嚴重度：低（一般評等：中）」寫法）。影響若發生亦限於可用性。不開新的 RR，也不需 D-06（D-06 用於高風險以上接受殘餘）。

14 日阻擋規則（03 號 §4：High 且有修補逾 14 日未升才擋）**不適用**，因為即使採用次要來源，本條亦非 High／Critical。Medium 的規範時限見 §6。

## 6. 流程判斷

### 6.1 須開 CR-007（標準變更）

03 號 §2 Go toolchain 列原文：「後續修補版以 CR（標準變更）更新，且須先驗證 `sast-gosec`／`sca-govulncheck` 皆綠。」並規定精確釘版、**禁止 `1.27.x`／`stable`**、go.mod 與三處 `setup-go` 須一致、go.mod 不加 toolchain 行。這與 CR-006 相同，應開 CR-007，不可併入已結案的 CR-006，也不可當成無 CR 的小改。

變更管理對「標準變更」的定義是低風險、已有既定程序、可重複，示例含修補版更新。「緊急變更」適用正式環境 SEV1／SEV2 止血，或已被利用的漏洞。本案沒有正式環境事故，也沒有已知被利用的證據，**不走緊急變更**。

### 6.2 修補時限（03 號 §5）

| 嚴重度 | 目標修復時限（發現起算） |
|---|---|
| Critical | 7 日內修復，或下線受影響功能／使用者接受殘餘 |
| High | 14 日 |
| Medium | **30 日（追蹤）** |
| Low | 下一個里程碑前評估 |

若採次要來源 Medium，從條目發布日 2026-11-11 起算最遲 **2026-12-11**；從本專案首次偵測（run 44481880764，2026-11-19）起算最遲 2026-12-19。**建議**不要等到期限（推論）：`sca-govulncheck` 已紅，且為 required check，會擋住進 main 的合併。

### 6.3 政策文字與 workflow 實作的落差（追蹤項）

03 號 §4：SCA「已知漏洞 **Critical** → **擋**；**High** 且有可用修補版本超過 **14 日**未升級 → **擋**」；「Medium／Low：追蹤」。一句阻擋規則同此。

現行 `.github/workflows/ci-devsecops.yml` 的 `sca-govulncheck` 步驟是 `govulncheck ./...`，**沒有**依嚴重度過濾；有發現即非 0。方案 A 把該 job 列為 required check，因此 Medium 發現在實務上仍會擋合併。

這是政策文字與實作的落差，**不是**紅燈合併或關閉檢查的理由。本檔列為追蹤項（暫不預編 SCR 號，以免與保留號衝突），建議在 CR-007 轉綠之後，由安全部與維運部另案對齊「§4 文字」與「workflow 實際擋法」，不在本次夾帶修改門檻。

### 6.4 例外與紅燈合併（03 號 §6、§7）

§6 第 5 點禁止：「『先合併再補』而無核准單。」§7 方案 A 四項 required checks 含 `sca-govulncheck`。緊急流程才允許記錄原因後略過部分掃描，且機密掃描與單元測試仍須通過；本案不符緊急定義。任何紅燈合併或把該 check 改為非必要，都必須使用者書面拍板並走 §6。**本意見不建議。**

## 7. 使用者決定（轉述）

來源：Grok Bot 轉述，widget **t432s1679**，時間 **2026-11-19 16:01**（台北時間，Asia/Taipei，UTC+8）。安全部未自行讀到使用者原話，以下記為**轉述**，不是安全部取得的核准證明。

轉述內容：

1. 開 CR，把 Go 從 1.27.3 升到 1.27.4（維運部起草）。
2. PR #37 等該 CR 進 main 後再合，且依 D-10 用一般 merge、不 rebase。
3. SCR-053（GOTOOLCHAIN）併進這次 CR。
4. 合併後做 G404 金絲雀；推金絲雀分支前仍須使用者核准。
5. 請安全部寫 06-security 正式編號意見檔（本檔）。

其後 Grok Bot 轉述：該 CR 已登記為 **CR-007**（Go 1.27.3 升 1.27.4，GO-2026-6859，併 SCR-053；此前 main 最大 CR 號為 CR-006）。安全部未自行取得編號登記的原話。上述第 1～5 項之轉述原文不改。

D-10 原文（repo main `docs/99-changelog/decision-log.md` 第 20 列；本機 `/workspace/projects/short-url/docs/99-changelog/decision-log.md` **沒有** D-21 以後各列，已落後，本檔以 repo 文本為準）：

> 規則一 `main-required-checks` 改 strict=true（SCR-011／012，安全部建議；屬 D-08 範圍）｜**同意**：合併前分支須與 main 同步，舊綠燈不得用於合併；……後合者先 update branch 並重取四綠與審查部「可合併」

因此：CR-007 進 main 之後，PR #37 必須先與 main 同步（用 merge，不用 rebase），並以**新**的四綠 run 為準；run 44481880764 的綠燈三項與當時的紅燈 SCA，皆不得作為同步後的合併依據。先前 CR-006 PR #31 因 D-10 merge 同步而不是單一 commit，已由 D-21 接受偏離——這是先例，不是本次預先接受偏離。

## 8. 建議 CR-007 範圍與安全需求

CR-007 範圍：Go 1.27.3→1.27.4，修 GO-2026-6859／CVE-2026-97054，併 SCR-053。條件編號 S1～S9。未見到維運草稿前，這些是安全部對範圍的要求，不是已核對通過的 patch。

| # | 條件 | 時點 | 負責 |
|---|---|---|---|
| S1 | 單一 commit（CR-007 本體；因 D-10 同步 main 而多出來的 merge commit 不計入「夾帶改動」）只處理 CR-007：`go.mod` 改 `go 1.27.4`、**不加** toolchain 行；`.github/workflows/ci-devsecops.yml` 三處 `go-version: "1.27.4"`，`check-latest: false` 與 setup-go action SHA 不變；三個 Go job 設 `GOTOOLCHAIN: local`（SCR-053）；檔頭註解改為現行 1.27.4。gosec 仍為 v2.30.0，h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=` 的比對步驟不改。禁止 `1.27.x`／`stable`。不夾帶門檻放寬、不改 job 名、不改 ruleset | PR | 維運 |
| S2 | PR 最新 head 的四項 required checks 都要綠。三個 Go job 的 log 須為 `go1.27.4`；`govulncheck` exit 0；不得出現把工具鏈切到非 1.27.4 的 `switching to go`。CR-006 曾把「建置用 Go 版本的斷言步驟」留到 SCR-053；本次既已併案，草稿宜補上斷言（執行中的 Go 必須是 go1.27.4，否則失敗）。安全部對該 head 出具書面確認；head 一變就要重做 | 合併前 | 維運（取證）／安全 |
| S3 | 合併後 main push run 四項全綠，log 印出 `go1.27.4`，且 `GOTOOLCHAIN=local` 生效（沒有默默下載其他工具鏈） | 合併後 | 維運 |
| S4 | G404 金絲雀：比照 CR-006 S4／CR-005 K4（workflow_dispatch 或不合併的分支，樣本沿用既有金絲雀）。合併後 7 日內完成。**推金絲雀分支前須經使用者核准**（不得以本檔或轉述取代）。預期 `sast-gosec` 紅燈（G404 HIGH、Issues 1、exit 1），取 run 與 log 後刪除分支並留證 | 合併後 7 日內 | 維運／安全覆核 |
| S5 | S3、S4 完成後，安全部改版 03 號 §2 的 Go 列為 1.27.4，並註明 SCR-053 已由 CR-007 執行。維運同步 01-ci-pipeline §2.1 現行工具鏈列。根目錄 README.md／README.en.md 的 1.27.3 釘版句一併改 | S4 之後 | 安全／維運 |
| S6 | 關閉 CR-006 留下的 S6：G5 部署清單改為「正式建置用的 Go 版本與 CI 相同（1.27.4）」，並附證據。不得繼續只寫 1.27.3 | G5 前 | 維運 |
| S7 | 若回滾：CI 與 go.mod 回到 1.27.3，GOTOOLCHAIN 相關改動一併回滾；安全部 7 日內重訂期限。禁止放寬門檻、關閉 required check、或無核准單先合併 | 回滾時 | 維運／安全 |
| S8 | PR #37 等 CR-007 進 main 後再合。同步 main 用一般 merge，不 rebase（D-10；轉述第 2 項）。同步後須重取四綠；舊 run 44481880764 不得用於合併。若新 head 相對「main＋原測試改動」還有別的差異，須先送安全部重核 | PR #37 合併前 | 研發／總協調；安全部視差異重核 |
| S9 | SCR-053 須在 S2、S3 都證實 `GOTOOLCHAIN: local` 已生效後，才可在後續文件結案。不得只改註解、不設環境變數 | 合併前後 | 維運／安全 |

S1 允許的附帶文件改動（若維運希望同一 PR 處理文件）：僅限與 CR-007 直接對應、且不放寬門檻的說明文字。程式與 workflow 的本體仍須符合「同一 commit、範圍如上」。文件也可以另開 PR，不阻擋 CR-007 本體。

## 9. 驗收標準

合併前（綁定當時 PR head 與 run，head 變動即作廢）：

1. 四項 required checks 皆 success。
2. `sca-govulncheck` 的 govulncheck **exit 0**，輸出無 GO-2026-6859。
3. 三個 Go job 的工具鏈為 **go1.27.4**（setup-go log 或等價 L1）。
4. 正式／可執行產出若有建置，`go version -m` 為 go1.27.4。
5. S1 範圍檢查通過：go.mod 無 toolchain 行；三處 setup-go 與 go.mod 皆為 1.27.4；gosec pin／h1 未改；GOTOOLCHAIN=local 已設。
6. 安全部出具綁定該 head 的書面確認。

合併後：

7. main push run 四項全綠，log 為 go1.27.4。
8. G404 金絲雀：在使用者核准推分支之後執行；`sast-gosec` 預期紅燈（G404 HIGH、Issues 1、exit 1）；分支刪除並留證（比照 CR-006 S4）。

PR #37：

9. 僅在 CR-007 的 merge 進入 main 之後，才考慮合併。
10. 以 merge 同步 main（不 rebase），並以同步後的新四綠為準。

## 10. 對 CR-007 草稿的評估檢查清單（待維運草稿）

維運部提出 CR-007 草稿（含擬議 patch／workflow／go.mod，以及目錄 SHA256SUMS）後，安全部依下列項目核對。**目前全部待填，不得預先打勾。**

| # | 檢查項 | 結果（待填） |
|---|---|---|
| 1 | 草稿使用編號 CR-007；類型為標準變更 | 待核對 |
| 2 | 擬議 go.mod 僅將 `go` 行改為 `1.27.4`，無 toolchain 行，模組圖無夾帶升級 | 待核對 |
| 3 | 擬議 workflow：三處 `go-version: "1.27.4"`；`check-latest: false`；setup-go SHA 未改；gosec 安裝與 h1 比對未改 | 待核對 |
| 4 | 三個 Go job 皆設 `GOTOOLCHAIN: local`（或等價、且覆蓋相同範圍） | 待核對 |
| 5 | 是否補上 Go 版本斷言步驟；若有，失敗條件是否足夠（不是 go1.27.4 即失敗） | 待核對 |
| 6 | 未放寬 §4 門檻、未改 job 名、未把 required check 改為可略過、未改 ruleset | 待核對 |
| 7 | 範圍符合 S1；同一 commit 包含 go.mod 與三處 setup-go（及 GOTOOLCHAIN） | 待核對 |
| 8 | 回滾說明清楚（含 GOTOOLCHAIN） | 待核對 |
| 9 | G404 金絲雀計畫符合 S4（含「推分支前須使用者核准」） | 待核對 |
| 10 | 文件影響清單含 03 號、01-ci-pipeline、根目錄 README、G5 清單（S5／S6），且不改寫歷史 evidence | 待核對 |
| 11 | 安全部對擬議檔做 `sha256sum` 核對，並把草稿 SHA256SUMS 寫入後續確認檔 | 待核對 |

核對通過後，本檔再小版修訂（依 D-25：現行檔名不變，舊版另存快照），狀態改為對該草稿的「同意（附條件）」或「要求修改」。

## 11. 未結項與殘餘風險

| 項 | 說明 | 嚴重度 | 處理 |
|---|---|---|---|
| GO-2026-6859 | 現行 go1.27.3 標準庫；govulncheck 判可達；本專案情境風險低 | 情境低；一般評等依次要來源為 Medium | 以 CR-007 升 1.27.4 關閉。關閉前依 §6.2 追蹤，無需 D-06 |
| SCR-053 | GOTOOLCHAIN 預設 auto，可能默默下載工具鏈 | 資訊 | 併入 CR-007（S1／S9）。最遲原定 2026-11-30 的檢視期限，改由 CR-007 執行 |
| 政策與 workflow 落差 | §4 寫 Medium 追蹤，CI 對任何 govulncheck 發現都失敗 | 資訊 | 本次不改門檻。CR-007 轉綠後另案對齊 |
| CR-006 S6 | G5 清單尚未改寫正式建置 Go 版本 | — | 由 CR-007 S6 改寫為 1.27.4 |
| PR #37 | 測試補件；目前因 SCA 紅燈不能合 | — | S8 |
| SCR-060～063 等既有開放項 | 與本次無關 | — | 維持原追蹤，不在 CR-007 關閉 |
| 金絲雀分支 | 推送前尚未取得使用者核准 | — | S4；不得提前推 |

不因本項開新的 RR。

## 12. 證據索引

目錄：`docs/06-security/evidence/go-2026-6859/`（只新增，未改既有 06-security 正文）。

- **SHA256SUMS 的 sha256：** `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f`
- 列數：66。安全部 2026-11-19 15:57:22（Asia/Taipei，UTC+8，取自 `date`）執行 `sha256sum -c SHA256SUMS`，全部 OK。
- 本 v0.1 未為了引用再新增證據檔，SUMS 未重算。

主要檔案：`02-vuln-go-dev-GO-2026-6859.json`、`03-osv-GO-2026-6859.json`、`05-nvd-CVE-2026-97054.json`、`06-ghsa-rg98-f588-44xg.json`、`07-go-dl-mode-json-selected.json`、`08-go-devel-release-go1.27-excerpt.txt`、`09-golang-announce-go1.27.4.txt`、`10-go1.27.4-tarball-sha256.txt`、`11-pr-37.json`、`12-run-44481880764.json`、`13-run-44481880764-jobs.json`、`14-`／`15-` main 最近綠燈 run、`16-commit-00fedc2d.json`、`17-commit-80bac18a.json`、`19-` job log 403、`40-`／`41-`（`1.27.3` 命中列表；此為證據檔名，**不是** 06-security 正文編號）、`scans/`（go1.27.3 exit 3 與 go1.27.4 exit 0 等）。

## 修訂紀錄

| 版本 | 日期 | 作者 | 摘要 |
|---|---|---|---|
| v0.1 | 2026-11-19 | 安全部 | 初稿。評估 GO-2026-6859／升 Go 1.27.4；同意開 CR（標準變更，附條件 S1～S9）；SCR-053 依轉述併案；PR #37 依 D-10 待 CR 進 main 後再以 merge 同步。使用者決定來源為 Grok Bot 轉述 t432s1679。狀態：草稿 |
| v0.1（編號註記） | 2026-11-19 | 安全部 | CR 編號已登記為 CR-007（範圍：Go 1.27.3→1.27.4，修 GO-2026-6859／CVE-2026-97054，併 SCR-053）。註記時間 2026-11-19 16:07:36（UTC+8，取自 `date`）；來源為 Grok Bot 轉述。檔名改為 `39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`。版本維持 v0.1（初版、尚未入庫）。使用者決定仍標為 Grok Bot 轉述 t432s1679 |
