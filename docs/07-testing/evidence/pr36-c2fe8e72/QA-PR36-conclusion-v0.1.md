---
文件：PR #36（chi v5.3.0→v5.4.0）品保書面結論
版本：v0.1
狀態：送審
作者：品保部
日期：2026-11-04（UTC+8；取證 11:57～12:05）
綁定 head：c2fe8e728dec1f8a5106207abfa9275a71e44a6b（分支 fix/ENG-020-chi-v5.4.0）
綁定 run：41769083734（ci-devsecops，pull_request，attempt 1）
base／merge-base：36b97c2bd4326858aec74c6a59b78ae583d167a2（main，PR #35 merge）
對應退回項：PR36-R1（審查紀錄 `/workspace/review-PR36-2026-11-04.md` 第 67 行）
對應需求：SEC-010（NFR-004；SI-05）；ENG-020
證據目錄：`/workspace/rebuild/pr36-qa/evidence/`（下稱 E/）；完整性見 `/workspace/rebuild/pr36-qa/SHA256SUMS`
---

# PR #36 品保書面結論

> GitHub 全程唯讀：沒有 commit、push、留言、重跑或設定變更。未登入取得 head／run／check-runs；job log 與 artifact 未登入回 403／401（E/00 第 19 行），改用已登入 `gh` 唯讀讀取。
> 本機重跑使用全新 clone `/workspace/tmp-qa-pr36/{base,head}`，Go 1.27.3、`GOTOOLCHAIN=local`。探針只放在另外複製的 `probe-{base,head}` 目錄，repo 與 clone 都沒有改動（`git status` 0 行）。
> 標示「agent 轉述，品保未直接查證」的項目，是品保沒有親自核對的內容。

## 0. 審查紀錄中交給品保的項目
| 來源（審查紀錄行號） | 要求 | 本文對應 |
|---|---|---|
| 第 8、39～43 行 | 缺品保結論；需要品保判斷回歸範圍（405 Allow 去重、F2） | 全文 |
| 第 67 行 PR36-R1 | 綁定全長 head 與 run 41769083734；測試數升版前後一致（181）；405 Allow 去重與 F2 的回歸判斷；SEC-010／CHK-SEC-010 追溯；附證據與 SHA256SUMS | §1～§4、§7 |
| 第 61 行 ①、第 63 行 ③、第 71 行 S2 | 追蹤紀錄缺漏（屬總協調／安全部，品保只在 §3 標出追溯缺口） | §3 |

## 1. 判定總表
| # | 項目 | 判定 | 證據（路徑：行號） |
|---|---|---|---|
| V0-1 | head＝c2fe8e72…（未登入 ls-remote `refs/pull/36/head`＝未登入 API `.head.sha`） | **PASS** | E/00-head-run-binding.txt：4、7；E/ls-remote.txt：3 |
| V0-2 | base＝merge-base＝36b97c2b…；PR open、未合併；head 的 parent 是 base（ahead 1／behind 0） | **PASS** | E/00：3、8、9；E/local-git-head-base.txt：1～4；E/compare.json（`merge_base_commit.sha`、`ahead_by`） |
| V0-3 | diff 只有 go.mod（+1／−1）與 go.sum（+2／−2），沒有改程式碼 | **PASS** | E/local-git-head-base.txt：5～6；E/pr36-files.json；安全部 diff.txt 第 9～10、20～23 行 |
| V0-4 | run 41769083734：head_sha 相符、pull_request、completed／success | **PASS** | E/00：12；E/run.json |
| V0-5 | 4 項 required check（sca-govulncheck、sast-gosec、secrets-gitleaks、unit-test）都屬於 run 41769083734，結果都是 success；與 ruleset 24629805 的 required contexts 相同 | **PASS** | E/00：14～17、21～24；E/check-runs.json |
| V1-1 | CI 測試數：base push run 41765546124 與 PR run 都是 pass 181／fail 0／skip 0（`-race -json`） | **PASS** | E/01-test-counts.txt：2、3；E/ci-unit-test-job.log：218（`go test -race -json ./...`）、234（`--- PASS: TestENG011…`） |
| V1-2 | 本機全新 clone、`-count=1 -race`：merge-base 與 head 都是 181／0／0，exit 0 | **PASS** | E/01：4、5；E/local-base-test-race.exit、E/local-head-test-race.exit |
| V1-3 | 4 份結果的測試名稱集合相同（181 筆，指紋 fbf1bb17…），研發部 pre／post 也是 181 | **PASS** | E/01：6～7、9～12 |
| V1-4 | CT 14 筆（6 個頂層＋8 個子測試）在 base 與 head 都通過 | **PASS** | E/01：2～5（CT_pass=14）、14～27 |
| V1-5 | 覆蓋率 `-coverpkg=./...`：base 與 head 都是 80.9%（去重後 474/586＝80.887%），`go tool cover -func` 報表逐行相同 | **PASS** | E/local-base-cover.txt：13；E/local-head-cover.txt：13；E/local-coverage-exact.txt：1～3 |
| V2-1 | 405 Allow 去重（上游 v5.3.2 #1029）：會改變本服務的可觀察回應；狀態碼不變 | **PASS（行為改善）＋需補回歸測試** | §2.1 |
| V2-2 | QUERY 方法（上游 v5.3.1 #1132）：會改變本服務的可觀察回應；狀態碼不變 | **PASS（行為改善）＋需補回歸測試** | §2.2 |
| V2-3 | Mount 修正（v5.3.2 #1148、v5.4.0 #1159）：本 repo 沒有用到 | **PASS（不適用）** | E/02-grep-chi-usage.txt：2 |
| V2-4 | compress／wrap_writer（v5.3.1 #1127、v5.3.2 #1151／#1156、v5.4.0 #1007／#1174／#1185）：本 repo 沒有 import middleware | **PASS（不適用）** | E/02：3～6 |
| V3 | SEC-010 追溯：需求→變更→掃描證據可以接上，但有缺口 | **PASS（有缺口，不阻擋）** | §3 |

## 2. chi 行為變更的回歸判斷
舊版本：base go.mod `github.com/go-chi/chi/v5 v5.3.0`（E/probe-405-allow-base.txt 第 1 行，取自 base clone 的 go.mod）。涵蓋版本：v5.3.1、v5.3.2、v5.4.0（E/chi-releases.txt：15～69；E/chi-compare-commits.txt 共 29 個 commit）。本 repo 只用到 `chi.NewRouter` 與 `chi.URLParam`（E/02：15～18）。`.Mount(`、`middleware.`、`Compress`、`MethodNotAllowed(`、`ClientIPFrom` 都是 0 筆，測試對 Allow 標頭的斷言也是 0 筆（E/02：2～12）。另外 2 筆 `.Query(` 是 `database/sql` 的查詢，和 chi 無關（E/02 檔尾）。

探針：以本專案真實的 `NewRouter` 加一個純 chi 對照組，分別在 v5.3.0 與 v5.4.0 上執行。原始碼在 E/probe-405-allow_test.go.txt，輸出在 E/probe-405-allow-base.txt 與 E/probe-405-allow-head.txt。

### 2.1 405 Allow 去重
- 上游：v5.3.2「Don't duplicate methods in Allow: header for 405 responses」（E/chi-releases.txt：48）；程式碼是 `tree.go` 的 `slices.Contains`（安全部 chi-v530-v540.diff：797、808）。
- 實測：`POST /health` 與 `HEAD /health` 在 v5.3.0 回 `Allow="GET,GET"`，在 v5.4.0 回 `Allow="GET"`（base：3、9；head：3、9）。其他路徑沒有變化（base／head 第 4～6 行）；純 chi 對照組從 `GET,GET,GET` 變成 `GET`（第 11 行）。狀態碼都維持 405。
- 判斷：這是行為改善。PR #19 複審 S7「POST /health 回兩行 Allow: GET」原本只是資訊級的已知問題（`docs/gates/gate-G4-PR19-2026-10-19-recheck-01.md` 第 62～66、93 行），本次升版會順帶修正。新行為符合 README 第 68 行「帶有列出允許方法的 `Allow` 標頭」（E/04-readme-405-c2fe8e72.txt）。
- 現有測試覆蓋：只斷言 405 狀態碼與安全標頭（`internal/httpapi/security_headers_test.go:68`、`internal/integration/security_headers_test.go:191`；E/02：20～21），**沒有斷言 Allow**。所以去重這個行為目前沒有任何測試保護，日後換版或退版都不會被測出來。

### 2.2 QUERY 方法
- 上游：v5.3.1「support http QUERY method」（E/chi-releases.txt：61）；`methodMap` 新增 `QUERY`（diff：761、780）。
- 實測：`QUERY /health` 與 `QUERY /abcd1234` 在 v5.3.0 回 405、`Allow=""`（沒有 Allow），在 v5.4.0 回 405、`Allow="GET"`（base：7～8；head：7～8）。狀態碼不變。本 repo 沒有註冊任何 QUERY 路由。
- 判斷：這是行為改善，符合 README 第 68 行。未知方法（例如 `FOO`）在兩版都回 405 且沒有 Allow（base／head 第 10 行），這是升版前就存在的狀況，不是本 PR 造成的，列為 OBS-01。

### 2.3 Mount 修正、compress 變更
- Mount：#1148（Mount／Route 樣式衝突時不再丟失 handler）與 #1159（把 router 掛到自己身上會 panic，diff：739）。本 repo 沒有呼叫 `Mount`／`Route`（E/02：2），不受影響，**不需要回歸測試**。
- compress／wrap_writer／ContentCharset／Logger 等都在 `middleware` 套件，本 repo 沒有 import（E/02：3～6），不受影響，**不需要回歸測試**。
- 安全部 F1（ClientIPFromXFF）：本 repo 沒有使用（E/02：12）。

### 2.4 需要補的回歸測試
| TC ID | 層級 | 步驟 | 預期結果 | 是否阻擋合併 |
|---|---|---|---|---|
| **UT-HR-405-ALLOW**（建議放在 `internal/httpapi`） | 單元（httptest） | 1. `srv := NewRouter(adapter)`；2. 依序送出 `POST /health`、`HEAD /health`、`DELETE /api/v1/urls`、`PUT /api/v1/urls/abcd1234/stats`、`POST /abcd1234`、`QUERY /health`；3. 讀取 `res.Header().Values("Allow")` | 每個請求都回 405、主體為空、沒有 Content-Type。`Values("Allow")` **只有 1 個值**：前兩個與 `QUERY /health` 是 `GET`，`DELETE /api/v1/urls` 是 `POST`，`PUT …/stats` 與 `POST /abcd1234` 是 `GET`。另外要通過 `assertBaselineHeaders` | **不阻擋**（見下文） |
| **IT-HTTP-405-ALLOW**（可選；擴充 `exerciseAllResponseKinds` 的 405 列） | 整合 | 對真實 httptest.Server 送 `DELETE /api/v1/urls` 與 `POST /health` | `Allow` 標頭只有一行，值分別是 `POST`、`GET` | 不阻擋 |

DoD 判斷：§3 T1 要求「本任務影響之公開方法」要有單元測試，但本 PR 沒有改任何公開方法或程式碼（V0-3）。T3 綠燈已滿足（V1）。D1 不適用，因為契約與 README 不需要修改，新行為反而更符合 README。S1 SEC 必須項沒有迴歸（V1、§3）。因此依 DoD（`docs/07-testing/08-definition-of-done-v0.1.md` 第 45～48、57、68、70 行），這個缺口**不阻擋合併**。不過 Allow 是 README 第 68 行明文承諾的對外行為，建議用後續 PR 補上 UT-HR-405-ALLOW，在 G5 前關閉，並同步更新 07-test-cases 與追溯矩陣（DoD D2）。

## 3. SEC-010 追溯
| 環節 | 內容 | 出處 | 狀態 |
|---|---|---|---|
| 需求 | SEC-010「CI 必須啟用 SCA；對約定嚴重等級阻擋合併；維護修補時限政策」 | `docs/06-security/01-sec-requirements-v0.2.md` 第 33 行 | ✅ |
| 門檻 | govulncheck v1.8.0；dependency-review fail-closed；Critical 擋、High 超過 14 日擋；**Medium／Low 只追蹤**；go.sum 必須存在 | `docs/06-security/03-ci-security-gates-v0.3.md` 第 52、82、178 行 | ✅ |
| 矩陣列 | SEC-010｜CI SCA｜TC＝**CHK-SEC-010**；設計欄「同上」（CI 門檻文件）；矩陣沒有證據欄 | `docs/07-testing/02-traceability-matrix-v0.1.md` 第 76 行 | ✅（無證據欄） |
| 案例 | CHK-SEC-010「CI SCA 門檻與鎖檔／SBOM」 | `docs/07-testing/07-test-cases-v0.1.md` 第 160 行 | ⚠️ SBOM 不存在（審查紀錄第 50 行已列） |
| 觸發 | Dependabot #1：GHSA-j6qf-3m9c-vwj3／CVE-2026-114437，medium，`<= 5.3.2`，first_patched 5.4.0，open，建立於 2026-10-27 16:37（UTC+8） | E/dependabot-alert-1.json（品保用 gh 唯讀親自查證） | ✅ |
| 變更 | go.mod chi v5.3.0→v5.4.0；go.sum 只換 chi 兩列；commit trailer `SEC-010 ENG-020` | 安全部 diff.txt 第 9～10、20～23 行；研發部 git-show-stat.txt 第 14 行 | ✅ |
| 掃描證據（CI） | run 41769083734 sca-govulncheck：`No vulnerabilities found.`；dependency-review 沒有 Critical，Dependency Changes 為 `-chi@5.3.0`／`+chi@5.4.0` | E/ci-sca-govulncheck-job.log：219、245、256、257 | ✅（說明見下） |
| 修補證據（漏洞庫） | OSV 查詢 v5.3.0 → GHSA-j6qf-3m9c-vwj3；v5.4.0 → 無 | E/vulndb-check.txt：9～10；安全部 osv-v530.json、osv-v540.json | ✅ |
| 追蹤／關閉 | Medium 依門檻要「追蹤」，30 日期限到 2026-11-26（UTC+8）；repo 內沒有追蹤紀錄 | 審查紀錄第 50、71 行（S2） | ❌ 缺 |

**缺口（品保標出，不阻擋本 PR）：**
1. **govulncheck 偵測不到這則公告**。Go 漏洞庫（vuln.go.dev）的 chi/v5 只有 GO-2025-3770、GO-2026-4316／5774／5775／5777，沒有對應 GHSA-j6qf 的 GO 編號（E/vulndb-check.txt：5）。base push run 41765546124 在 v5.3.0 上 govulncheck 也是 `No vulnerabilities found.`（E/base-ci-sca-govulncheck-job.log：204），研發部升版前的 verbose 輸出也一樣（研發部 pre-govulncheck-verbose.txt 第 30 行）。dependency-review 只擋 Critical，Medium 不會出現。所以 run 41769083734 的 SCA 綠燈**不能**當成「已修補」的證據，只能證明「沒有引入 govulncheck 已知漏洞」。修補證據要靠 Dependabot 與 OSV（上表）。這是 SEC-010 工具鏈的覆蓋缺口，建議安全部評估：在 SEC-010 證據中把 OSV-Scanner（門檻第 52 行已列為備援）或 Dependabot 告警狀態納入判準。
2. 矩陣沒有本 PR 的變更列（CR-006 有第 205 行，本 PR 沒有），也沒有 CHK-SEC-010 執行證據。建議品保下一版矩陣（v0.7）新增「PR #36 chi v5.4.0」列：CHK-SEC-010；本文；E/。這屬於品保自己的待辦，不阻擋合併。
3. 追蹤紀錄缺漏（S2）與 SBOM 不存在（CHK-SEC-010 字面要求），已由審查紀錄第 50、71 行列出，不重複開缺陷。

## 4. 缺陷與觀察
| ID | 嚴重度 | 描述 | 重現步驟 | 預期結果 | 是否阻擋 |
|---|---|---|---|---|---|
| DEF-PR36-01 | 輕微（測試缺口） | README 第 68 行承諾的 405 `Allow` 標頭沒有任何測試斷言；這次升版改變了 Allow 的內容（去重、QUERY），現有 181 個測試都沒有察覺 | 1. 在 head 執行 `rg -n 'Allow"' --type go`，結果 0 筆；2. 在 v5.3.0 與 v5.4.0 各跑一次 E/probe-405-allow_test.go.txt，`POST /health` 的 Allow 從 `GET,GET` 變成 `GET`，181 個測試的結果都沒有差異 | 存在 UT-HR-405-ALLOW（§2.4），並且在 Allow 重複或缺漏時會失敗 | 否 |
| OBS-01 | 資訊 | 未知方法（`FOO /health`）回 405 但沒有 Allow，與 README 第 68 行「帶 Allow」字面不完全一致；v5.3.0 與 v5.4.0 都一樣，不是本 PR 造成的 | 執行探針，看第 10 行 | 由設計部決定改成 501 或補上 Allow，或是在 README 註明 | 否 |

## 5. 與研發部、安全部、審查部說法的差異
| # | 說法 | 品保實測 | 結論 |
|---|---|---|---|
| 1 | 研發部、審查紀錄第 29 行：181 pass／0 fail | 4 份結果都是 181／0／0，名稱集合也相同 | 相符 |
| 2 | 審查紀錄第 25 行：go.sum「2 行」 | 實際是換掉 2 行，diff 為 +2／−2 | 用詞差異，不影響結論 |
| 3 | 審查紀錄第 36 行、安全部 F2：F2 是「v5.4.0 還有其他行為變更」 | QUERY 在 v5.3.1；Allow 去重、Mount 衝突修正、compress 萬用字元在 v5.3.2；Mount 自掛 panic、wrap_writer flush 在 v5.4.0 | 版本歸屬不精確；三版合計後內容相符 |
| 4 | 安全部 F2：「本 repo 沒用到，影響很低」 | Mount／compress 確實沒用到。但 **QUERY 與 Allow 去重屬於 mux 核心**，確實改變了本服務 405 回應的 Allow（§2.1、§2.2） | **部分不符**：影響方向是改善，不是零影響 |
| 5 | 審查紀錄第 29 行：「測試只檢查 405 狀態碼，不比對 Allow」 | 相符（E/02：10～11、20～21） | 相符，因此列 DEF-PR36-01 |
| 6 | 審查紀錄第 64 行、run 綠燈被視為 SEC-010 已達成 | govulncheck 在 v5.3.0 也是綠燈，漏洞庫沒有收錄這則公告 | SCA 綠燈不是修補證據（§3 缺口 1） |
| 7 | 安全部 go-test.txt | 只有 `ok` 列，沒有 -json 計數，無法用來佐證 181 | 181 由品保 CI artifact 與本機重跑佐證 |
| 8 | 研發部 SHA256SUMS cac4bc19…、安全部 026ade9f… | 重算相同；`-c` 分別 31/31、22/22 OK，exit 0；目錄內的檔案都有列入 | 相符（E/03-upstream-sums-verify.txt：2、25～26、28、60～61） |
| 9 | 審查紀錄 §1 的推送核准與時機決定（transcript 075650ac、67cef426）、§7 凍結檔 | 品保沒有讀取這些 transcript 與凍結檔 | **agent 轉述，品保未直接查證** |
| 10 | 審查紀錄第 40 行：品保 transcript c32c407f 最後活動是 11/03 16:58 | 品保沒有另外查證 | **agent 轉述，品保未直接查證** |

## 6. 整體結論
**有條件 PASS**（綁定 head c2fe8e728dec1f8a5106207abfa9275a71e44a6b、run 41769083734）。
- 從品保角度，**不阻擋合併**：head、base、run 都綁定正確，四項 required check 都綠燈；升版前後的測試數、測試名稱、CT 14 筆與覆蓋率 80.9%（474/586）完全一致；chi 行為變更中，會影響本服務的兩項（Allow 去重、QUERY）都是改善，其餘不適用。
- 條件（合併後追蹤，在 G5 前關閉）：
  - C1：研發部補上 UT-HR-405-ALLOW，關閉 DEF-PR36-01。
  - C2：品保在矩陣 v0.7 補上 PR #36 變更列與 CHK-SEC-010 證據。
  - C3：安全部評估 govulncheck 漏洞庫的覆蓋缺口（§3 缺口 1），總協調依 S2 補上 Medium 追蹤紀錄（期限 2026-11-26，UTC+8）。
- 如果 head 或 run 有變動，本結論失效，需要重新取證。

## 7. 證據清單（E/ 重點）
00-head-run-binding.txt、01-test-counts.txt、02-grep-chi-usage.txt、03-upstream-sums-verify.txt、04-readme-405-c2fe8e72.txt；ls-remote.txt、pr36-api.json、pr36-files.json、compare.json、run.json、check-runs.json、jobs.json、artifacts.json、required-contexts.txt、rulesets.txt；ci-unit-test-job.log、ci-sca-govulncheck-job.log、base-ci-sca-govulncheck-job.log、base-run.json、base-check-runs.txt；ci-artifact/go-test.json、ci-artifact-base/go-test.json；local-{base,head}-{goversion.txt,test-race.json,test-race.exit,cover.txt,cover.out,cover-func.txt}、local-coverage-exact.txt、local-git-head-base.txt；probe-405-allow-{base,head}.txt、probe-405-allow_test.go.txt；chi-releases.txt、chi-compare-commits.txt；vulndb-check.txt、dependabot-alert-1.json；opencc-s2tw-check.txt。

## 修訂紀錄
| 版本 | 日期 | 作者 | 說明 |
|---|---|---|---|
| v0.1 | 2026-11-04 | 品保部 | 初版，回應 PR36-R1 |
