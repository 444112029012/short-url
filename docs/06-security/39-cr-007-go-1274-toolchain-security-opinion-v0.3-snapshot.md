---
文件：CR-007（升 Go 1.27.4；GO-2026-6859／CVE-2026-97054，併 SCR-053）安全評估意見
版本：v0.3
狀態：對維運 CR-007 v0.2 同意進入 PR 階段（附條件；推送／開 PR／合併／金絲雀推送須使用者核准；尚未出具綁定 PR head 的合併前確認）
負責角色：安全部
專案代號：SHORTURL
對應 CR：CR-007（範圍：Go 1.27.3→1.27.4，修 GO-2026-6859／CVE-2026-97054，併 SCR-053；由維運部起草）
綁定：維運 CR-007 **v0.2**（`CR-007-ci-go-1.27.4-v0.2.md` sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`，461 行；維運目錄 SHA256SUMS sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`，74 列、64 筆校驗；patch `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e`；`ci-devsecops.proposed.yml` sha256 `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775`；`go.mod.proposed` sha256 `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77`；擬議 commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`；base `00fedc2d131b58e23961df6f410776fc39dd280f`）。本體與 v0.1 核對時相同。v0.1 草稿核對（當時綁定 `CR-007-ci-go-1.27.4-v0.1.md` sha256 `2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de`；維運草稿 SUMS `a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`，44 列）見本檔 v0.2。背景仍綁：PR #37 head `80bac18a9ce721cc6303194bbbd0e7a3b90adebe`；CI run 44481880764。head 一變，與該 head 有關的 CI 結論即須重核
依據：03 號 §2／§4／§5／§6；05 號（殘餘風險接受規則）；35 號（CR-006 先例與 SCR-053）；變更管理（標準／緊急變更定義）；decision-log D-10、D-25（以 repo main `00fedc2d` 上文本為準）；維運 CR-007 v0.2 正文與目錄 SHA256SUMS；安全部對 v0.2 的複核（`docs/06-security/evidence/cr-007-review-v0.2/`）；v0.1 草稿核對見 v0.2
證據：`docs/06-security/evidence/go-2026-6859/`，SHA256SUMS sha256 `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f`（66 列；安全部 2026-11-19 15:57:22（UTC+8，取自 `date`）執行 `sha256sum -c` 全部 OK）。草稿核對證據：`docs/06-security/evidence/cr-007-review/`，SHA256SUMS sha256 `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5`（66 列；安全部 2026-11-19 16:24:17（UTC+8，取自 `date`）執行 `sha256sum -c` 全部 OK）。v0.2 複核證據：`docs/06-security/evidence/cr-007-review-v0.2/`，SHA256SUMS sha256 `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b`（21 列；安全部 2026-11-19 16:57:53（UTC+8，取自 `date`）執行 `sha256sum -c` 全部 OK）。維運目錄（v0.2）SHA256SUMS sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`（74 列、64 筆校驗，安全部 2026-11-19 16:55:43（UTC+8，取自 `date`）執行 `sha256sum -c` 全部 OK）。v0.1 當版 SUMS `a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`（44 列）仍作歷史引用
版本來源：v0.1 原文＝`39-cr-007-go-1274-toolchain-security-opinion-v0.1-snapshot.md`（sha256 `94fd2f88f98667d1cf725431172f8baf12cd36eea83da84e1613fb603f18d579`，快照凍結不改）。v0.2 原文＝`39-cr-007-go-1274-toolchain-security-opinion-v0.2-snapshot.md`（sha256 `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e`，與改版前現行檔位元組一致；快照凍結不改）。本檔 `-v0.1.md` 為現行 v0.3（依 D-25：同一檔名放最新版）
撰寫時間：v0.3 開始於 2026-11-19 17:00:17（UTC+8，取自 `date`），完成時間以檔案 mtime 為準。v0.2 開始於 2026-11-19 16:29:37（UTC+8，取自 `date`）。v0.1 開始於 2026-11-19 16:03:29（UTC+8，取自 `date`）。CR 編號登記為 CR-007 的註記時間為 2026-11-19 16:07:36（UTC+8，取自 `date`）；來源為 Grok Bot 轉述
---

# CR-007 安全評估意見

## 1. 結論

**同意 CR-007 v0.2，進入 PR 階段（附條件，見 §8、§10、§11）。無必改項。** CR-007 範圍為：Go 1.27.3→1.27.4，修 GO-2026-6859／CVE-2026-97054，併 SCR-053。本 v0.3 是對維運部 CR-007 v0.2（擬議 commit `97033905`，base `00fedc2d`；正文 sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`，目錄 SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`）的文件同步與複核結論（本體與 v0.1 核對時相同，§10 對 v0.2 仍成立）；**不是**對尚未存在的 PR head 的合併前書面確認，也**不是**推送、開 PR、合併或推金絲雀的核准。推送、開 PR、合併、金絲雀推送須使用者核准。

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

CR-007 範圍：Go 1.27.3→1.27.4，修 GO-2026-6859／CVE-2026-97054，併 SCR-053。條件編號 S1～S9。維運部已提出 CR-007 v0.1 草稿，其後交付 v0.2；§10 已就 v0.1 逐項核對，且因本體未變，對 v0.2 仍成立。下列為安全部對範圍的要求；本體 patch 與草稿文件的核對結果見 §10、§11。合併前仍須對實際 PR head 依 S2 出具書面確認（head 一變即作廢）。

| # | 條件 | 時點 | 負責 |
|---|---|---|---|
| S1 | 單一 commit（CR-007 本體；因 D-10 同步 main 而多出來的 merge commit 不計入「夾帶改動」）只處理 CR-007：`go.mod` 改 `go 1.27.4`、**不加** toolchain 行；`.github/workflows/ci-devsecops.yml` 三處 `go-version: "1.27.4"`，`check-latest: false` 與 setup-go action SHA 不變；三個 Go job 設 `GOTOOLCHAIN: local`（SCR-053）；檔頭註解改為現行 1.27.4。gosec 仍為 v2.30.0，h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=` 的比對步驟不改。禁止 `1.27.x`／`stable`。不夾帶門檻放寬、不改 job 名、不改 ruleset | PR | 維運 |
| S2 | PR 最新 head 的四項 required checks 都要綠。三個 Go job 的 log 須為 `go1.27.4`；`govulncheck` exit 0；不得出現把工具鏈切到非 1.27.4 的 `switching to go`／`downloading go1.`。三個 Go job 須在 setup-go 之後加入斷言步驟「Assert Go toolchain is go1.27.4 (SCR-053)」（位置與原文見表後 §8.1）。執行中的 Go 必須是 go1.27.4，否則失敗。安全部對該 head 出具書面確認；head 一變就要重做。**此為安全部要求，維運草稿 v0.1 已採用，尚待 CI 實測（L8）。** | 合併前 | 維運（取證）／安全 |
| S3 | 合併後 main push run 四項全綠，log 印出 `go1.27.4`，且 `GOTOOLCHAIN=local` 生效（沒有默默下載其他工具鏈） | 合併後 | 維運 |
| S4 | G404 金絲雀：比照 CR-006 S4／CR-005 K4（workflow_dispatch 或不合併的分支，樣本沿用既有金絲雀）。合併後 7 日內完成。**推金絲雀分支前須經使用者核准**（不得以本檔或轉述取代）。預期 `sast-gosec` 紅燈（G404 HIGH、Issues 1、exit 1），取 run 與 log 後刪除分支並留證 | 合併後 7 日內 | 維運／安全覆核 |
| S5 | **（v0.2 建議拆分，標為安全部建議，非政策改寫。）** v0.1 原文：S3、S4 完成後，安全部改版 03 號 §2 的 Go 列為 1.27.4，並註明 SCR-053 已由 CR-007 執行；維運同步 01-ci-pipeline §2.1 現行工具鏈列；根目錄 README.md／README.en.md 的 1.27.3 釘版句一併改（時點「S4 之後」）。**建議：**根目錄 README.md／README.en.md 的釘版句可隨本體 commit（符合 S1 允許的附帶文件（見本節表後段落；該段在 v0.1 為第 161 行，本版為第 162 行）；維運草稿 v0.1 已納入，僅改第 16 行 1.27.3→1.27.4，系列描述「Go 1.27.x」維持不變）。03 號 §2 與 01-ci-pipeline §2.1 在 **S3**（main 四項綠燈且 log 為 go1.27.4）之後即可改，不必等 S4；若審查部／維運傾向仍等 S4，亦接受。 | README 隨本體（建議）；03／01 於 S3 之後（建議；等 S4 亦接受） | 安全／維運 |
| S6 | 關閉 CR-006 留下的 S6：G5 部署清單改為「正式建置用的 Go 版本與 CI 相同（1.27.4）」，並附證據。不得繼續只寫 1.27.3 | G5 前 | 維運 |
| S7 | 若回滾：CI 與 go.mod 回到 1.27.3，GOTOOLCHAIN 相關改動一併回滾；安全部 7 日內重訂期限。禁止放寬門檻、關閉 required check、或無核准單先合併 | 回滾時 | 維運／安全 |
| S8 | PR #37 等 CR-007 進 main 後再合。同步 main 用一般 merge，不 rebase（D-10；轉述第 2 項）。同步後須重取四綠；舊 run 44481880764 不得用於合併。若新 head 相對「main＋原測試改動」還有別的差異，須先送安全部重核 | PR #37 合併前 | 研發／總協調；安全部視差異重核 |
| S9 | SCR-053 須在 S2、S3 都證實 `GOTOOLCHAIN: local` 已生效後，才可在後續文件結案。不得只改註解、不設環境變數 | 合併前後 | 維運／安全 |

S1 允許的附帶文件改動（若維運希望同一 PR 處理文件）：僅限與 CR-007 直接對應、且不放寬門檻的說明文字。程式與 workflow 的本體仍須符合「同一 commit、範圍如上」。文件也可以另開 PR，不阻擋 CR-007 本體。維運草稿擬議 commit `97033905` 另含兩個根目錄 README 第 16 行釘版句，§10 第 7 項判定符合本段。

### 8.1 S2 斷言步驟原文與失敗條件

**此為安全部要求，維運草稿 v0.1 已採用，尚待 CI 實測（L8）。** 三個 Go job（`sast-gosec`、`sca-govulncheck`、`unit-test`）各加一個步驟，名稱為「Assert Go toolchain is go1.27.4 (SCR-053)」，放在該 job 的 `actions/setup-go` **之後**，且：

- `sast-gosec`：在「Install gosec」之前；
- `sca-govulncheck`：在「Ensure go.sum present」之前；
- `unit-test`：在「go vet」之前。

三處步驟的 `run` 區塊須相同，原文如下：

```bash
set -euo pipefail
got="$(go env GOVERSION)"
echo "go env GOVERSION=${got}"
if [ "${got}" != "go1.27.4" ]; then echo "::error::expected go1.27.4, got ${got}"; exit 1; fi
```

失敗條件：`go env GOVERSION` 的值不是 `go1.27.4` 即 exit 1，並輸出 `::error::`。預期成功輸出含 `go env GOVERSION=go1.27.4`。同一 job 的完整 log **不得**出現把工具鏈切到非 1.27.4 的 `switching to go` 或 `downloading go1.`。本機模擬（`evidence/cr-007-review/assert/`，成功檔 sha256 `aea4faa306aaf10329d8e1613a2b926da3b54770a77b7a98e05d7aa32fab40fa`、失敗檔 sha256 `0fbe4ca350874a78782837c4dab0a34c1e7b5a1ff6a295f34b1b99f55fb452bd`）僅供參考，不能代替 CI。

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

## 10. 對 CR-007 草稿的評估檢查清單

已依維運部 CR-007 v0.1 草稿核對；本 v0.3 確認該核對對 CR-007 v0.2 仍成立（patch、`ci-devsecops.proposed.yml`、`go.mod.proposed`、commit `97033905` 與 v0.1 核對時相同）。詳細結論與證據索引見 `docs/06-security/evidence/cr-007-review/12-section10-checklist.txt`（sha256 `b73162294693776b9abaabcf42f72a4ec5f0eceaaa49fb686bd701ff42faa4e7`）及同目錄 `SHA256SUMS`（sha256 `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5`）。v0.2 複核見 `docs/06-security/evidence/cr-007-review-v0.2/11-security-review-CR-007-v0.2.md` 及同目錄 `SHA256SUMS`（sha256 `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b`）。下列結果與該 checklist 一致；本 v0.3 未改動已入列的證據檔。

| # | 檢查項 | 結果 |
|---|---|---|
| 1 | 草稿使用編號 CR-007；類型為標準變更 | **PASS**。CR 檔頭與第 21 行列為標準變更 |
| 2 | 擬議 go.mod 僅將 `go` 行改為 `1.27.4`，無 toolchain 行，模組圖無夾帶升級 | **PASS**。對 base 僅第 3 行；無 toolchain 行；`go.sum` 未改；`go list -m all`（go1.27.4＋`GOTOOLCHAIN=local`）與 base 相同；`go mod tidy` 無額外差異；`go mod verify` exit 0 |
| 3 | 擬議 workflow：三處 `go-version: "1.27.4"`；`check-latest: false`；setup-go SHA 未改；gosec 安裝與 h1 比對未改 | **PASS**。套用後行號 64、101、152；SHA、`check-latest: false`、gosec v2.30.0／h1、govulncheck v1.8.0 不變。去掉 job env、斷言並還原 go-version 後，三個 Go job 其餘內容與 base 相同；`secrets-gitleaks` 未動 |
| 4 | 三個 Go job 皆設 `GOTOOLCHAIN: local`（或等價、且覆蓋相同範圍） | **PASS**。job 層級（與 `runs-on` 同層）；gitleaks 未設；無 workflow 層級 env |
| 5 | 是否補上 Go 版本斷言步驟；若有，失敗條件是否足夠（不是 go1.27.4 即失敗） | **PASS**（設計與本機模擬）；**待實測**（CI／L8）。位置與失敗條件符合 §8.1。本機：go1.27.4＋local 為 `go env GOVERSION=go1.27.4`、exit 0；go1.27.3＋local 為 `::error::expected go1.27.4, got go1.27.3`、exit 1 |
| 6 | 未放寬 §4 門檻、未改 job 名、未把 required check 改為可略過、未改 ruleset | **PASS**（就本機 commit／草稿而言）。job 名與門檻不變；commit 不含 ruleset |
| 7 | 範圍符合 S1；同一 commit 包含 go.mod 與三處 setup-go（及 GOTOOLCHAIN） | **PASS**（附說明）。`9703390518f25e162a9d2a7d17bd62d5b0bea120` 為單一 parent（`00fedc2d`）的非 merge commit。`git show --stat` 為 4 檔：workflow、`go.mod`、`README.md`、`README.en.md`。兩個 README 只改第 16 行釘版句，符合 S1 允許的附帶文件 |
| 8 | 回滾說明清楚（含 GOTOOLCHAIN） | **PASS**。CR §7 含 workflow／go.mod 回滾 sha256，GOTOOLCHAIN 與斷言一併回滾，README 若已合併則一併還原 |
| 9 | G404 金絲雀計畫符合 S4（含「推分支前須使用者核准」） | **PASS**。§9.4 ⑬：7 日內、分支 `canary/cr007-g404-red`、推分支前須使用者在維運部聊天核准並綁定 SHA |
| 10 | 文件影響清單含 03 號、01-ci-pipeline、根目錄 README、G5 清單（S5／S6），且不改寫歷史 evidence | **PASS**（附建議：README 時點見 S5）。01-ci-pipeline v0.2.6 草稿已備、不在本體 commit；03 號由安全部辦理；G5 列為後續 |
| 11 | 安全部對擬議檔做 `sha256sum` 核對，並把草稿 SHA256SUMS 寫入後續確認檔 | **PASS**。維運 SHA256SUMS sha256 `a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`（44 列）全部 OK；具名檔雜湊相符。交付清單寫 `proposed.yml`，實際檔名為 `ci-devsecops.proposed.yml`（雜湊 `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775` 相符） |

本 v0.2 即對 CR-007 v0.1 草稿的上述核對結果（依 D-25：現行檔名不變，v0.1 另存快照）。本 v0.3 確認：因本體未變，§10 第 1～11 項對 CR-007 v0.2（正文 sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`，目錄 SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`）仍成立。狀態為對 CR-007 v0.2「同意進入 PR 階段（附條件）」。合併前仍須對實際 PR head 依 S2／§9 出具書面確認；head 一變即作廢。

## 11. 安全部評估結論（對維運 CR-007 v0.2）

本 v0.3 只做文件同步，不改 S1～S9 與 §10 檢查項的實質結論。v0.2 對 CR-007 v0.1 草稿的核對仍有效；因 patch／`ci-devsecops.proposed.yml`／`go.mod.proposed`／commit 與當時相同，§10 第 1～11 項對 CR-007 v0.2 仍成立。對 v0.2 的複核依據見 `docs/06-security/evidence/cr-007-review-v0.2/`（SHA256SUMS sha256 `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b`；意見檔 `11-security-review-CR-007-v0.2.md`）及下列補寫。查證與推論的區分以該次複核為準，本節不另臆造。

- **同意 CR-007 v0.2，進入 PR 階段（附條件 S1～S9）。無必改項。**
- 本機驗證（含斷言成功／失敗路徑、govulncheck／build／vet／test、gosec h1、G404 樣本）**不能**代替 CI，尤其不能代替 L8。
- **待 CI 實測：** L8（斷言步驟，並判定 setup-go 環境輸出為 `GOTOOLCHAIN='local'`）；L1（三個 Go job 為 go1.27.4，且 setup-go 環境輸出須為 `GOTOOLCHAIN='local'`；基準 main run 41777183872 為 `'auto'`。取值為既有 setup-go 環境輸出，不新增 workflow 步驟，不超出已核可的 patch `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e`。殘餘：若 setup-go 不再列印該欄，L1 可能在環境其實正確時誤失敗，待 CI 實測，不事先改 workflow）；L3（不得出現 `switching to go`／`downloading go1.`）；L4～L7；PR 最新 head 的四項 required checks 全綠。通過後安全部再出具綁定該 head 的書面確認。此待實測清單與 v0.2 相同；僅將 L1 的 `GOTOOLCHAIN` 由「記錄」改為「判定」，與 CR v0.2 §5.1 L1／L8 一致。
- **L5：** 已取證。run 41777183872 為 Files 57／Lines 7485／Nosec 0／Issues 0。來源為維運 log 副本 sha256 `4f67d36a838a30cf11bf58ae40843f67ae8f60a9ded22f9107d1dd4c5cb97016`。安全部自己取 job／run log 為 HTTP 403（2026-11-19 16:55:17～16:55:20，Asia/Taipei，UTC+8）。v0.2 所引 `08-run-41777183872.json`、`08-run-41777183872-jobs.json` 仍在 `evidence/cr-007-review/`。
- **L7：** 基準 181 pass／0 fail／0 skip 為品保本機暫定基準。該 run 的 CI artifact 已過期（`total_count=0`）。PR 與合併後的兩個 run 須下載 CI artifact 核對，不得用本機數代替當次 CI；若 main 前進須重取。
- **G404 樣本：** 路徑 `internal/cr007canary/canary.go`（維運本機樣本 `/workspace/rebuild/cr-007/evidence-canary-g404-sample/internal/cr007canary/canary.go`），sha256 `85a5477ceda79813088f1470727f4d1ff2fce241bc145a689892f8d4779126a4`，第 12 行 `rand.Intn`。本機 gosec v2.30.0（h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`）於套用既有 patch 的獨立 worktree 執行：exit 1、G404 HIGH、Issues 1。分支 `canary/cr007-g404-red` 尚未建立、尚未推送。推分支前須使用者本人在維運部聊天核准並綁定當時完整 SHA。
- **go1.27.4 tarball：** linux-amd64 sha256 `7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840`。安全部於 2026-11-19 16:52（CST，Asia/Taipei，UTC+8）重取 `go.dev/dl/?mode=json` 並重算本機既有 tarball，與官方清單相符。
- **actions/setup-go 對 1.27.4 的解析：** 2026-11-19 16:19（CST，Asia/Taipei，UTC+8）取得 `actions/go-versions` 的 `versions-manifest.json`，已含 `1.27.4` 且 `stable: true`。manifest sha256 `54d9d41b7a75b460c7aa2cea013144b70da8b40fcfb77e29d8542e7178cbdef0`（見 `07-go-versions-fetch-meta.txt`，sha256 `a922fc0dcac5a3b11a4b7e8ac338dccc8d7324084ff8c2d1517db9eae70b9593`）。此為查證當時的公開清單；CI 上是否解析成功仍以 L1 為準。
- **S5 時點**仍待確認：03 號 §2 與 01-ci-pipeline §2.1 可在 S3 之後改，等 S4 亦接受（安全部建議，非政策改寫）。
- **推送、開 PR、合併、金絲雀推送須使用者核准。** 本檔與任何轉述都不得取代該核准。

## 12. 未結項與殘餘風險

| 項 | 說明 | 嚴重度 | 處理 |
|---|---|---|---|
| GO-2026-6859 | 現行 go1.27.3 標準庫；govulncheck 判可達；本專案情境風險低 | 情境低；一般評等依次要來源為 Medium | 以 CR-007 升 1.27.4 關閉。CR-007 v0.2 已同意進入 PR 階段；關閉前依 §6.2 追蹤，無需 D-06 |
| SCR-053 | GOTOOLCHAIN 預設 auto，可能默默下載工具鏈 | 資訊 | 維運草稿已設 job 層級 `GOTOOLCHAIN: local` 並加斷言。CR v0.2 將 L1／L8 的 setup-go 環境輸出 `GOTOOLCHAIN='local'` 升為判定（安全部接受；與 S3／S9 相容，不需改 patch）。須在 S2、S3 都證實已生效（含 L8／L1／L3）後，才可在後續文件結案 |
| CI 待實測 | L8、L1（含 `GOTOOLCHAIN='local'` 判定）、L3、L4～L7、四項 required checks | — | PR 開出後取證；本機結果不能代替 |
| L5／L7 基準數字 | L5 已取證 57／7485／0／0（Files／Lines／Nosec／Issues；維運 log 副本 sha256 `4f67d36a…7016`）。L7 的 181 為品保本機暫定基準；CI artifact 已過期（`total_count=0`）。安全部自己取 log 仍為 403 | — | L5 基準已補。L7 於 PR／合併時改用 CI artifact；main 前進須重取 |
| L1 判定殘餘 | 取值為既有 setup-go 環境輸出。若 setup-go 不再列印 `GOTOOLCHAIN` 欄，L1 可能誤失敗 | 資訊 | 待 CI 實測；不事先改 workflow／patch |
| 政策與 workflow 落差 | §4 寫 Medium 追蹤，CI 對任何 govulncheck 發現都失敗 | 資訊 | 本次不改門檻。CR-007 轉綠後另案對齊 |
| CR-006 S6 | G5 清單尚未改寫正式建置 Go 版本 | — | 由 CR-007 S6 改寫為 1.27.4 |
| PR #37 | 測試補件；目前因 SCA 紅燈不能合 | — | S8；等 CR-007 進 main 後以一般 merge 同步，舊 run 不得用 |
| S5 時點 | README 已納入本體 commit；03／01 文件時點見 S5 建議 | — | 仍待確認。建議項，非必改：03／01 可在 S3 後改；審查部／維運若傾向仍等 S4，亦接受 |
| SCR-060～063 等既有開放項 | 與本次無關 | — | 維持原追蹤，不在 CR-007 關閉 |
| 金絲雀分支與推送／開 PR／合併 | 本機樣本已核對（sha256 `85a5477c…26a4`，第 12 行 `rand.Intn`，gosec 紅燈如預期）。分支尚未建立。尚未取得使用者核准 | — | S4 與 §11；推分支前須使用者核准並綁定 SHA；不得以本檔或轉述取代 |

不因本項開新的 RR。

## 13. 證據索引

漏洞評估目錄：`docs/06-security/evidence/go-2026-6859/`（v0.1 既有；v0.2 與本 v0.3 未改該目錄）。

- **SHA256SUMS 的 sha256：** `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f`
- 列數：66。安全部 2026-11-19 15:57:22（Asia/Taipei，UTC+8，取自 `date`）執行 `sha256sum -c SHA256SUMS`，全部 OK。

主要檔案：`02-vuln-go-dev-GO-2026-6859.json`、`03-osv-GO-2026-6859.json`、`05-nvd-CVE-2026-97054.json`、`06-ghsa-rg98-f588-44xg.json`、`07-go-dl-mode-json-selected.json`、`08-go-devel-release-go1.27-excerpt.txt`、`09-golang-announce-go1.27.4.txt`、`10-go1.27.4-tarball-sha256.txt`、`11-pr-37.json`、`12-run-44481880764.json`、`13-run-44481880764-jobs.json`、`14-`／`15-` main 最近綠燈 run、`16-commit-00fedc2d.json`、`17-commit-80bac18a.json`、`19-` job log 403、`40-`／`41-`（`1.27.3` 命中列表；此為證據檔名，**不是** 06-security 正文編號）、`scans/`（go1.27.3 exit 3 與 go1.27.4 exit 0 等）。

草稿核對目錄：`docs/06-security/evidence/cr-007-review/`（v0.2 引用；v0.3 未改該目錄內已入列檔案）。

- **SHA256SUMS 的 sha256：** `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5`
- 列數：66。安全部 2026-11-19 16:24:17（Asia/Taipei，UTC+8，取自 `date`）執行 `sha256sum -c SHA256SUMS`，全部 OK。
- 維運 v0.1 當版 SHA256SUMS sha256 `a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`（複本 `01-ops-SHA256SUMS.copy`）。
- 主要引用：`12-section10-checklist.txt`（sha256 `b73162294693776b9abaabcf42f72a4ec5f0eceaaa49fb686bd701ff42faa4e7`）、`assert/success-go1.27.4.txt`（`aea4faa3…`）、`assert/fail-go1.27.3.txt`（`0fbe4ca3…`）、`07-go-versions-fetch-meta.txt`（`a922fc0d…`）、`08-run-41777183872.json` 與 `08-run-41777183872-jobs.json`。

CR-007 v0.2 複核目錄：`docs/06-security/evidence/cr-007-review-v0.2/`（本 v0.3 引用；未改該目錄內已入列檔案，亦未改其 SHA256SUMS）。

- **SHA256SUMS 的 sha256：** `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b`
- 列數：21。安全部 2026-11-19 16:57:53（Asia/Taipei，UTC+8，取自 `date`）執行 `sha256sum -c SHA256SUMS`，全部 OK。
- 維運目錄（v0.2）SHA256SUMS sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`（74 列、64 筆校驗；安全部 2026-11-19 16:55:43（UTC+8，取自 `date`）執行 `sha256sum -c` 全部 OK）。
- 主要引用：`11-security-review-CR-007-v0.2.md`、`04-log-independent-extract.txt`、`06-gosec-canary.txt`、`05-go-dl-mode-json.json`、`05-tarball-sha256-recompute.txt`、`10-unauth-job-log-403.txt`。

## 修訂紀錄

| 版本 | 日期 | 作者 | 摘要 |
|---|---|---|---|
| v0.1 | 2026-11-19 | 安全部 | 初稿。評估 GO-2026-6859／升 Go 1.27.4；同意開 CR（標準變更，附條件 S1～S9）；SCR-053 依轉述併案；PR #37 依 D-10 待 CR 進 main 後再以 merge 同步。使用者決定來源為 Grok Bot 轉述 t432s1679。狀態：草稿 |
| v0.1（編號註記） | 2026-11-19 | 安全部 | CR 編號已登記為 CR-007（範圍：Go 1.27.3→1.27.4，修 GO-2026-6859／CVE-2026-97054，併 SCR-053）。註記時間 2026-11-19 16:07:36（UTC+8，取自 `date`）；來源為 Grok Bot 轉述。檔名改為 `39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`。版本維持 v0.1（初版、尚未入庫）。使用者決定仍標為 Grok Bot 轉述 t432s1679 |
| v0.2 | 2026-11-19 | 安全部 | 依據對維運 CR-007 v0.1 草稿的評估（`evidence/cr-007-review/`，SHA256SUMS sha256 `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5`；維運草稿 SUMS `a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`，CR 文件 `2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de`，patch `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e`，commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`，base `00fedc2d131b58e23961df6f410776fc39dd280f`）。§10 填入核對結果（第 1～4、6～11 項 PASS；第 5 項設計與本機模擬 PASS、CI 待 L8；第 7 項附說明：commit 為 4 檔含兩份 README 第 16 行）。S2 補上斷言步驟原文與失敗條件（維運草稿已採用，尚待 CI 實測）。S5 建議拆分（README 隨本體；03／01 於 S3 之後即可，等 S4 亦接受；非政策改寫）。新增 §11 評估結論：同意進入 PR 階段、無必改項；推送／開 PR／合併須使用者核准。v0.1 原文另存 `39-cr-007-go-1274-toolchain-security-opinion-v0.1-snapshot.md`（sha256 `94fd2f88f98667d1cf725431172f8baf12cd36eea83da84e1613fb603f18d579`）。依 D-25 現行檔名不變。使用者決定仍標為 Grok Bot 轉述 t432s1679 |
| v0.3 | 2026-11-19 | 安全部 | 依據對維運 CR-007 v0.2 的複核（`evidence/cr-007-review-v0.2/11-security-review-CR-007-v0.2.md`；該目錄 SHA256SUMS sha256 `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b`；CR v0.2 sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`；維運目錄 SHA256SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`）。只做文件同步，不改 S1～S9 與 §10 的實質結論。檔頭改綁 CR-007 v0.2。§11：L1 由「記錄」改為「判定」（三個 Go job 的 setup-go 環境輸出須為 `GOTOOLCHAIN='local'`，基準 run 41777183872 為 `'auto'`；取值為既有 setup-go 環境輸出，不新增 workflow 步驟，不超出 patch `c30369b2…`；註明若 setup-go 不再列印該欄，L1 可能誤失敗，待 CI 實測）。補寫 L5 已取證 57／7485／0／0（維運 log 副本 `4f67d36a…`；安全部自己取 log 為 403）、L7 的 181 為品保本機暫定基準且 CI artifact 已過期、G404 樣本與本機 gosec 結果、go1.27.4 tarball 於 2026-11-19 16:52 重取官方清單並重算相符。結論：同意 CR-007 v0.2、無必改項；待 CI 實測清單不變；推送／開 PR／合併／金絲雀推送須使用者核准；S5 時點仍待確認（03／01 可在 S3 後，等 S4 亦接受）。不得把轉述寫成核准。v0.2 原文另存 `39-cr-007-go-1274-toolchain-security-opinion-v0.2-snapshot.md`（sha256 `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e`）。v0.1 快照不動。依 D-25 現行檔名不變。使用者決定仍標為 Grok Bot 轉述 t432s1679 |
