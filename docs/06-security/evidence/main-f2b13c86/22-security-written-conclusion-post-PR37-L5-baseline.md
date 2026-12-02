# 22 號：安全部對 PR #37 合併後（main `f2b13c86`、run 46599040301）之 L5 新記錄基準書面結論

- **編號**：22 號（安全部合併後書面；依 39 號 v0.4 §8 **S6**，以本 main push run 重取 L5 記錄基準）
- **性質**：安全部只讀審查意見。本文件**不是**推送、開 PR、合併或部署核准，也不回溯構成合併授權。
- **出具**：安全部
- **出具時間**：2026-12-01 15:43:36 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 15:37 Grok Bot 轉述使用者已於 15:31 合併 PR #37，記為 **relayed**。轉述值均已獨立查證，非照抄。合併決定屬於使用者本人；本號只記錄合併後取證。
- **對照書面**：
  - 17 號（CR-007 合併後 S3，main `90e55d61`、run 46582647201）sha256 `7e52c0032a140cd3aa8cf8fdef09187fd4cab0b028f4e3a697bb2e5547cb0d2f`
  - 18 號（同上 run 之 L7 結案）sha256 `ed34b3235611f745b30c7fffe71d9c0a33cbd519975172064a8a0a3c865ac0e6`；L7 為 181 pass／0 fail／0 skip，名稱集合指紋 `fbf1bb17009407486524e1af85ea13dbe32194a810f76c133d04ddb377718b59`
  - 當時 L5 記錄基準為 **57／7485／0／0**（17 號，run 46582647201）
  - PR #37 合併前 S8 書面在 `evidence/pr37-158d22f1/`（19 號及 L7 增補）。該目錄之 20 號於本號出具時正重編為 21 號，**本號未讀取、未改寫該目錄**；下文凡引用該 head 之 L5／L7，皆以本輪 API／log 與先前已對使用者報告的結論為限，不以該目錄現行檔為證。
- **本檔雜湊**：見同目錄 `SHA256SUMS`。

本輪只放本機，未 commit，未在 GitHub 留言／review／push。未改 03、39 號、README，亦未改既有 evidence。未改其他部門檔案。

---

## 0. 本號範圍

本號綁定 merge／main `f2b13c863a25ee9fa6fef813fefea51c789c8e86` 與 main **push** run **46599040301**，目的是：

1. 核對合併本身（parents、相對 PR head 的樹、`refs/heads/main`）。
2. 自本 run 的 CI log 重取 L1／L8、L4、**新的 L5 記錄基準**，並確認 gitleaks 與 govulncheck。
3. 記錄 L7 artifact 的 id 與官方 digest；匿名下載若為 401，L7 **不得寫 PASS**。
4. 寫入 S6 相關觀察：G5 部署清單仍由維運於 G5 前處理；本號只提供合併後 main 上可引用的 L5 記錄基準與判定規則。

本號不改 03 號正文中的基準寫法（屬後續文件 PR／S5），也不代替 G5 清單修訂。

---

## 1. 獨立查證：合併與 run

`git ls-remote`（2026-12-01 15:41:46 Asia/Taipei）：

- `refs/heads/main`＝`f2b13c863a25ee9fa6fef813fefea51c789c8e86`（與宣稱相符）
- `refs/pull/37/head`＝`158d22f17be9b9ff813c70ebd96800bbd617c343`
- 同一次查詢對 `refs/heads/canary/*` 無結果（與先前 S4 取證後刪分支相符，本號不重做 S4 簽核）

未驗證 API `GET /repos/…/pulls/37`：

- `state=closed`，`merged=true`，`merged_at`＝2026-12-01 15:31:19 Asia/Taipei
- `merge_commit_sha`＝`f2b13c863a25ee9fa6fef813fefea51c789c8e86`
- `merged_by`＝`444112029012`；head 仍為 `158d22f17be9b9ff813c70ebd96800bbd617c343`；API 所載 base sha 為合併時的 main `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`

merge commit（`GET /commits/f2b13c86…`）與兩親 commit：

- **parents**＝`90e55d61aea20d0a6eb021872ae8557a6c6b84ae` 與 `158d22f17be9b9ff813c70ebd96800bbd617c343`（一般 merge commit，兩個 parent，非 squash／rebase 單親；符合 D-10）
- **tree**＝`9a1ee6cb54eb6586e5667a401eec8059a6c8076e`，與 PR head `158d22f1` 的 tree **相同**
- `GET /compare/158d22f1…f2b13c86`：`ahead_by=1`（僅本 merge commit）、`behind_by=0`、**`files` 為空陣列**（樹無差異）
- `GET /compare/90e55d61…f2b13c86`：`ahead_by=4`（含 #37 本體 2 commit、同步 merge `158d22f1`、本 merge commit），**唯一變更檔**為 `internal/httpapi/method_not_allowed_test.go`（status=`added`，+69／−0）。此即相對於舊 main `90e55d61` 的 diff

run **46599040301**：

| 欄 | 查證值 |
|---|---|
| workflow | `ci-devsecops`（`.github/workflows/ci-devsecops.yml`） |
| event | **`push`** |
| head_branch | **`main`** |
| head_sha | **`f2b13c863a25ee9fa6fef813fefea51c789c8e86`** |
| status／conclusion | completed／**success** |
| run_attempt／run_number | 1／115 |
| 時間 | created／started 2026-12-01 15:31:22 Asia/Taipei；updated 15:32:41 Asia/Taipei |
| check_suite_id | 126031878355 |
| html_url | https://github.com/444112029012/short-url/actions/runs/46599040301 |

四項 job（皆 `head_sha=f2b13c86…`，status=completed，conclusion＝**success**）：

| Job | id | 開始 | 結束 |
|---|---|---|---|
| secrets-gitleaks | 142475304440 | 15:31:26 | 15:31:33 |
| sast-gosec | 142475303881 | 15:31:25 | 15:32:40 |
| sca-govulncheck | 142475304229 | 15:31:26 | 15:31:44 |
| unit-test | 142475304231 | 15:31:26 | 15:32:18 |

（上表時間皆為 Asia/Taipei，由 API 之 UTC 時間換算。）

三個 Go job：步驟 3 setup-go、步驟 4「Assert Go toolchain is go1.27.4 (SCR-053)」皆 success；gitleaks **無**該斷言。unit-test 含 `-race` JSON、ENG-011 步驟 success、已上傳 artifact。sca-govulncheck 的 dependency-review 為 skipped（符合 push 事件、PR-only）。

Artifact API（run 清單與 `GET /actions/artifacts/15462368975` 一致）：

| 欄 | 值 |
|---|---|
| id | **15462368975** |
| name | `go-test-json` |
| size_in_bytes | 16499 |
| expired | false |
| digest | **`sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc`** |
| created_at | 2026-12-01 15:32:16 Asia/Taipei |
| expires_at | 2026-12-15 15:32:15 Asia/Taipei |
| workflow_run.id | **46599040301** |
| workflow_run.head_sha | **`f2b13c863a25ee9fa6fef813fefea51c789c8e86`** |
| workflow_run.head_branch | `main` |

此 digest 與 unit-test log 上傳列「SHA256 digest of uploaded artifact zip is 00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc」**逐字相同**，Artifact ID 亦同為 15462368975。未驗證下載 **HTTP 401**（`Requires authentication`）。MCP 無 artifact 下載工具。**L7 計數待證**（見 §3）。

三個 Go job 與 gitleaks 的 checkout／`git log -1` 均為 `f2b13c863a25ee9fa6fef813fefea51c789c8e86`。

---

## 2. CI log 原文（run 46599040301）

四份 log 以 cursor-github MCP `get_job_logs` 取得，去圍欄後存於 `logs/`。出處見 `notes/00-log-provenance.txt`。

四 job 皆為 Operating System **Ubuntu 26.04.1 LTS**，Runner Image **ubuntu-26.04**，Image Version **20261122.9.1**（與 15 號 O1、17 號相同量級；本 PR 未改 `runs-on: ubuntu-latest`）。

三個 Go job log 皆有：

- `Setup go version spec 1.27.4`
- `go version go1.27.4 linux/amd64`
- setup-go 環境輸出 `GOTOOLCHAIN='local'`、`GOVERSION='go1.27.4'`、`GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'`（`GOTOOLCHAIN='auto'`＝0）
- 斷言步驟 success，並印出 `go env GOVERSION=go1.27.4`
- L1 指定 QA-S5 字樣 0 命中；L3 指定 `switching to go`／`downloading go1.` 計數 **0**

**L2（只記錄）**：三個 Go job cache key 皆為 `setup-go-Linux-x64-ubuntu26-go-1.27.4-fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`。雜湊段與 17 號所記 `fa608eb4…685b` 相符；前綴仍為 `ubuntu26`。三 job 皆為 cache hit 並自該 key 還原（本 run 未見 cache reserve 競爭）。不作判定。

**L4**：`mod	github.com/securego/gosec/v2	v2.30.0	h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`，且有 `gosec h1 OK`（腳本中的 `echo "gosec h1 OK"` 與實際輸出各 1 次）。安裝 `@v2.30.0`。步驟「Verify gosec module hash (CR-002)」success。log 中 `gosec h1 mismatch` 僅出現在腳本條件式，**無** `##[error]`。

**L5**：命令列仍為 `-fmt=text -no-fail=false -severity=high -tests ./...`。Results 區塊無列出任何 issue。Summary：

```
  Gosec  : dev
  Files  : 58
  Lines  : 7554
  Nosec  : 0
  Issues : 0
```

即 **58／7554／0／0**。步驟「Run gosec (block HIGH/CRITICAL)」success，job conclusion＝success。log 有掃描 `internal/httpapi/method_not_allowed_test.go`。

與舊基準（main `90e55d61`、run 46582647201，17 號：**57／7485／0／0**）相較：Files **+1**、Lines **+69**、Nosec 與 Issues 仍為 0。此差異恰與 §1 相對 `90e55d61` 的 compare／merge commit files 相符（只新增該測試檔，+69 行）；亦與 gosec 掃描到該新檔相符。因 `f2b13c86` 與 `158d22f1` 樹相同，此 Summary 與合併前對該 head 所報告的 58／7554／0／0 一致。

**L6**：只看「Run govulncheck」：安裝 `@v1.8.0`；`govulncheck ./...` 後 **`No vulnerabilities found.` 恰 1 次**；`This scan also found`＝0；**無 GO-2026-6859**；`Vulnerability #`＝0；步驟 success。此為 **push** 事件，dependency-review 未跑（符合 PR-only），不代替 L6。

**gitleaks**：安裝 8.21.2，checksums 釘選值核對列為 `gitleaks_8.21.2_linux_x64.tar.gz: OK`，`gitleaks detect --source . --verbose --exit-code 1` 輸出 **`no leaks found` 恰 1 次**，步驟與 job 皆 success，無 `##[error]`。

**L7（部分可見、計數待證）**：同 job L1 為 go1.27.4；指令 `go test -race -json ./...`（步驟 success）；ENG-011 步驟 success，log 有 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress (0.03s)`；上傳 artifact 15462368975，log 內 SHA256 digest 與 API 官方 digest 相符。JSON 本體未取得（401），故 **pass／fail／skip 計數與名稱集合指紋不得寫 PASS**。因本 merge 與 PR head `158d22f1` 樹相同，預期應與該 head 已核之 L7（189 pass／0 fail／0 skip）相符，**仍不得代替本 run 的 CI artifact**。

請維運或持有權限者（可比照 18 號：由已登入的 `gh` 唯讀下載 zip，安全部再以官方 digest `sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc` 獨立驗證）提供可對照該 digest 的複本。artifact id＝**15462368975**。

**L8**：三個 Go job 皆有指定名稱斷言「Assert Go toolchain is go1.27.4 (SCR-053)」、位於 setup-go 之後、success、`go env GOVERSION=go1.27.4`；setup-go 為 `GOTOOLCHAIN='local'`；gitleaks 無此步驟。

---

## 3. 逐項判定

### 3.1 本 main push run 之 L1～L8 與四綠

| # | 判定 | 說明 |
|---|---|---|
| 四項 required checks | **PASS** | 皆 success，見 §1 |
| L1 | **PASS** | 三個 Go job log 原文為 go1.27.4 |
| L2 | **記錄（不作判定）** | ubuntu26 前綴；雜湊段與 17 號相符。延續 15 號 O1 |
| L3 | **PASS** | 指定 grep＝0 |
| L4 | **PASS** | v2.30.0 指定 h1 與 `gosec h1 OK` |
| L5 | **PASS** | Summary 58／7554／0／0；Issues 0、Nosec 0、步驟／job exit 成功；Files／Lines 相對舊基準的 +1／+69 可由 diff 解釋 |
| L6 | **PASS** | 無 GO-2026-6859、`No vulnerabilities found.`＝1、無其他發現 |
| L7 | **待證** | artifact 15462368975 官方 digest 已記錄，本體未下載；log 可見步驟 success 與 TestENG011 PASS，不得代替計數 |
| L8 | **PASS** | 斷言步驟與 `GOTOOLCHAIN='local'` |
| gitleaks | **PASS** | `no leaks found`，步驟 success |

### 3.2 S6 與相關項

| # | 判定 | 說明 |
|---|---|---|
| **S6（本號主條：重取 L5 記錄基準）** | **本 run 之新記錄基準已成立**；**G5 清單仍待維運處理** | 見 §4、§5。本號提供可引用的新基準與判定規則，不代替 G5 清單改版 |
| S3（CR-007 合併後四綠） | 已由 17 號判定；本 run 為後續 main 先端的另一次 push，四綠與 L1／L8 再次成立，不改寫 17 號 |
| S4 | 先前已另出金絲雀簽核書面（`evidence/canary-de0d3225/`）。本號查詢時遠端無 `canary/*`。不重做簽核 |
| S5 | **待後續** | 本號依指示不改 03、39 號、README。03 號基準寫法是否改為 58／7554／0／0，留待後續文件 PR |
| S8 | **已完成（就合併本身）** | PR #37 已由使用者合併為一般 merge；本 run 為合併後 main push 四綠。本號不回溯構成合併授權 |
| S9 | **待後續文件** | SCR-053 結案仍應於文件中為之，不得只改註解 |

---

## 4. 新的 L5 記錄基準與判定規則

自本號出具起，對後續變更（含未來 PR 的 gosec Summary、以及 G5 前若需引用「現行 main 的 L5 記錄基準」）應改以本 run 為準：

- **綁定**：main `f2b13c863a25ee9fa6fef813fefea51c789c8e86`，run **46599040301**，job sast-gosec **142475303881**
- **新記錄基準（Files／Lines／Nosec／Issues）**：**58／7554／0／0**
- **舊記錄基準**（歷史，不廢 17 號）：main `90e55d61`、run 46582647201，**57／7485／0／0**

**判定規則（重申，不因基準檔數／行數更新而放寬）：**

1. **硬條件**（任一不成立則 L5 不得為 PASS）：**Issues＝0**、**Nosec＝0**、gosec 步驟與 job **成功結束**（本 workflow 為 `-no-fail=false`，對應 exit 0／conclusion＝success）。
2. **Files／Lines 不是固定門檻。** 相對現行記錄基準若有差異，必須能由該次提交相對比較對象的 **diff 解釋**（例如本號：+1 檔、+69 行＝新增 `internal/httpapi/method_not_allowed_test.go`，且 gosec 確有掃描該檔）。不能解釋時，不得只因 Issues＝0 就更新基準，須先送安全部重核。
3. 排除註記（nosec）必須維持 0；若未來出現 nosec，即使 Issues＝0 亦不得視為達標。
4. 命令列須維持 `-fmt=text -no-fail=false -severity=high -tests ./...`（或同等、且經安全部書面接受的變更）。本 run 未改命令列。

本號只更新「記錄基準」的引用值，**不修改** 03 號檔案。文件 PR 若要改 03 號，應寫入上述規則，避免再把 57／7485 或 58／7554 當成不可變的通過門檻。

---

## 5. S6 觀察（G5 清單由維運處理）

S6 在 39 號 v0.4 的原文要求是：G5 部署清單改為「正式建置用的 Go 版本與 CI 相同（1.27.4）」並附證據，不得只寫 1.27.3。

本輪以未驗證方式取得 main `f2b13c86` 上的 `docs/09-cicd-env/07-g5-deploy-checklist-v0.1.md`（HTTP 200，sha256 `7f697ce998f231872154e8e50c95a1d409ea796741e5d54e859e7adf10eb700b`，與本機只讀複本相同）。該檔仍為 **v0.1**、日期 2026-10-07、狀態「草稿待審查」；全文未檢出「正式建置用 Go 與 CI 相同（1.27.4）」或 1.27.3／1.27.4 釘版句。此為文件落差，**不是本 run 的 CI 缺陷**。

**觸發與負責**：維運於 **G5 前**更新該清單並附證據（正式建置 Go＝本 CI 的 go1.27.4，且 `GOTOOLCHAIN=local` 之約束與本 run 相符）。安全部本號已提供可引用的合併後 L5 記錄基準與本 run 的 L1／L8 取證；**不代替**清單改版，亦未改維運檔案。

---

## 6. 發現項（嚴重度）

| ID | 嚴重度 | 內容 |
|---|---|---|
| F1 | **記錄／資訊** | L2 cache key 前綴 ubuntu26（同 15 號 O1）。不作判定 |
| F2 | **待證** | 本 run 之 L7 artifact 15462368975 未下載；計數不得寫 PASS |
| F3 | **待後續／文件** | G5 清單尚未寫明正式建置 Go＝CI 1.27.4；由維運於 G5 前處理（S6 剩餘項） |
| F4 | **待後續／文件** | 03 號是否改寫 L5 記錄基準與判定規則，留待後續文件 PR；本號不改 03 |
| F5 | **無必改** | 本 merge 相對舊 main 只新增測試檔；本 run 四綠，L5 差異可由 diff 解釋，未發現須回滾或緊急變更的安全缺陷 |

---

## 7. 結論

在綁定 merge `f2b13c863a25ee9fa6fef813fefea51c789c8e86` 與 run **46599040301**（event=push、branch=main、`head_sha` 相同）的範圍內：

- `refs/heads/main` 即為該 sha。parents 為 `90e55d61` 與 `158d22f1`（一般 merge）。相對 `158d22f1` **樹無差異**（tree 皆為 `9a1ee6cb…076e`，compare 的 files 為空）。
- **四項 required checks 全綠。** L1、L3、L4、L5、L6、L8：**PASS**。L2：記錄。gitleaks：**PASS**。**L7：待證**。
- **新的 L5 記錄基準：58／7554／0／0**（本 run sast-gosec Summary）。相對舊基準 57／7485／0／0 的 +1 檔／+69 行，由新增 `internal/httpapi/method_not_allowed_test.go` 解釋。硬條件仍為 Issues 0、Nosec 0、exit 0。
- **S6**：記錄基準已依本 run 重取；G5 清單改版仍待維運於 G5 前完成。
- L7 待取得可對照官方 digest `sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc` 的 artifact **15462368975** 後，另出增補結案。

本意見不是合併或部署核准。合併已由使用者本人完成；後續 G5 與文件 PR 仍由使用者決定，轉述不得取代。

---

## 8. 待證與待後續清單

**待證（本 run，安全部未能取得）：**

1. L7：artifact **15462368975**（`go-test-json`，官方 digest `sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc`，size 16499，expired=false）之 Test 層級 0 fail、0 skip、以及 pass 計數與名稱集合指紋。提供方可為維運或持有 Actions 讀取權限者；程序可比照 18 號（`gh` 唯讀下載 zip，安全部以官方 digest 驗證）。預期（因樹與 `158d22f1` 相同，不得當作已證）：189 pass／0 fail／0 skip。

**待後續（不阻擋本號對 L5 新記錄基準的判定）：**

1. S6 剩餘：維運於 G5 前更新 `07-g5-deploy-checklist`，寫明正式建置 Go＝CI 1.27.4 並附證據。
2. S5／文件 PR：03 號改寫 L5 記錄基準與判定規則（以及既定的 1.27.4／SCR-053／O1 註記）；本號不改 03。
3. 若補得 L7 artifact，另出增補書面結案 L7（建議沿用 18 號口徑，不改寫本號正文或其 `SHA256SUMS`）。
4. 編號：本號為 22。金絲雀簽核與 PR #37 L7 增補曾共用 20 號；後者重編為 21 號之工作不在本目錄，本號未介入。

---

## 9. 失效條款

本結論在下列任一情形立即失效，須對當時 main 先端／run 重做：

1. `refs/heads/main` 不再是 `f2b13c863a25ee9fa6fef813fefea51c789c8e86`。
2. 對同一 sha 重跑，新 run 的 conclusion、任一 required job，或 L1～L8（含日後補得之 L7）與 run 46599040301 所載不同。
3. 補提供之 L7 artifact 無法對照官方 digest `sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc`，或其計數與本號待證項不符且無法由樹／diff 解釋。
4. 本證據目錄已列入 SHA256SUMS 的檔案被改寫，或 main 樹相對已核內容被改動。
5. 四項 required checks 或 ruleset 被改弱，或工具鏈被回滾以致 GO-2026-6859 再現。
6. 後續提交的 gosec Summary 出現 Issues≠0 或 Nosec≠0，或 Files／Lines 差異無法由該次 diff 解釋。此情形同時使「以 58／7554／0／0 為現行記錄基準」失效，須重取。

---

## 10. 既有證據目錄

本輪**只新增**本目錄，未改寫既有證據目錄或其 SUMS，亦未讀取或改寫 `evidence/pr37-158d22f1/`。出具時核對：

- `evidence/main-90e55d61/17-security-written-conclusion-CR-007-post-merge.md` sha256 `7e52c0032a140cd3aa8cf8fdef09187fd4cab0b028f4e3a697bb2e5547cb0d2f`
- `evidence/main-90e55d61/SHA256SUMS` sha256 `1a8d67c3886e6426e6e7e436374e94a93d3385b6055b2fc67062bb2af9546851`
- `evidence/main-90e55d61/18-security-addendum-CR-007-post-merge-L7-artifact.md` sha256 `ed34b3235611f745b30c7fffe71d9c0a33cbd519975172064a8a0a3c865ac0e6`
- `evidence/main-90e55d61/SHA256SUMS.addendum` sha256 `5be55f8d22cef7d797bac768a58aceb28fe61c886f9a4bfb45d6a4b15d7829a3`
