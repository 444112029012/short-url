# 17 號：安全部對 CR-007 合併後（main `90e55d61`、run 46582647201）之書面結論

- **編號**：17 號（安全部合併後書面；取 39 號 v0.4 §8 之 **S3、S4、S6、S8** 及相關合併後項）
- **性質**：安全部只讀審查意見。本文件**不是**推送、開 PR、合併或金絲雀核准，也不回溯構成合併授權。
- **出具**：安全部
- **出具時間**：2026-12-01 13:31:06 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 13:26 Grok Bot 轉述，記為 **relayed**。轉述值均已獨立查證，非照抄。
- **適用意見**：39 號現行檔（內容 v0.4）sha256 `72f1e10fe3b9376518fb9bd63c70dec4829135060c7e4b14e220b107c5902b0f`
- **前置書面**：14／15／16 號（PR #38 head `97033905`、run 46577913581）；16 號已將該 head 之 L7 結為 PASS、合併前意見改為無條件支持合併。本號是**合併後**取證，不改寫 14～16 號正文或其 SUMS。
- **本檔雜湊**：見同目錄 `SHA256SUMS`。

本輪只放本機，未 commit，未在 GitHub 留言／review／push。未改其他部門檔案。

---

## 0. 合併後應有的證據（依 39 號與 CR-007 v0.4）

| 條件 | 時點 | 合併後應有的證據 |
|---|---|---|
| **S3** | 合併後 | main 上的 **push** run：四項 required checks 全綠；三個 Go job 的 log 為 `go1.27.4`；`GOTOOLCHAIN=local` 已生效（無把工具鏈切到非 1.27.4 的 `switching to go`／`downloading go1.`）。CR v0.4 §5.1 並要求同一 main push run 的 **L1～L8** 成立 |
| **S4** | 合併後 7 日內 | G404 金絲雀（workflow_dispatch 或不合併分支，樣本沿用既有）。**推分支前須使用者本人核准**（不得以本檔或轉述取代）。預期 `sast-gosec` 紅燈（G404 HIGH、Issues 1、exit 1），取 run／log 後刪分支並留證 |
| **S5**（建議，非本任務主條，但與 03／01 文件相關） | S3 之後即可（等 S4 亦接受） | 安全部改版 03 號 §2 為 Go 1.27.4 並註明 SCR-053 已由 CR-007 執行；維運同步 01-ci-pipeline §2.1。README 釘版句已隨本體（此項已完成）。15 號建議在此次文件更新註記 `ubuntu-latest` 會滾動、L2 只記錄 |
| **S6** | G5 前 | G5 部署清單改為「正式建置用的 Go 版本與 CI 相同（1.27.4）」並附證據；不得只寫 1.27.3 |
| **S8** | PR #37 合併前 | CR-007 進 main 後，以**一般 merge**（不 rebase，D-10）同步 main，再重取四綠；舊 run 44481880764 不得用於合併。若新 head 相對「新 main＋原測試改動」還有別的差異，須先送安全部重核 |
| **S9**（相關） | 合併前後 | S2 與 S3 都證實 `GOTOOLCHAIN: local` 後，才可在後續文件將 SCR-053 結案 |
| **GO-2026-6859 期限** | 建議最遲 2026-12-11（39 號 §6.2，自條目發布日 2026-11-11 起算次要來源 Medium） | main 上 govulncheck 不再列出該項，且執行中工具鏈為 go1.27.4 |

---

## 1. 獨立查證：合併與 run

`git ls-remote`（2026-12-01 13:27:50 Asia/Taipei）：`refs/heads/main`＝`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（**未再前進**）。`refs/pull/38/head` 仍為 `9703390518f25e162a9d2a7d17bd62d5b0bea120`。未見 `refs/heads/canary/cr007-g404-red`。

未驗證 API `GET /repos/…/pulls/38`：

- `state=closed`，`merged=true`，`merged_at`＝2026-12-01 13:23:50 Asia/Taipei
- `merge_commit_sha`＝`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（與宣稱相符）
- `merged_by`＝`444112029012`；head 仍為 `97033905`，API 所載 base sha 仍為 `00fedc2d`（合併前 base）

merge commit（`GET /commits/90e55d61…` 與本機物件）：

- **parents**＝`00fedc2d131b58e23961df6f410776fc39dd280f` 與 `9703390518f25e162a9d2a7d17bd62d5b0bea120`（一般 merge commit，非 squash／rebase 單親）
- **tree**＝`3f7ac34d0af979e09b73c8d4c2c893bf45d05942`，與 PR head `97033905` 的 tree **相同**
- 相對 `00fedc2d` 只改 **4 檔**（+31／−7）：`.github/workflows/ci-devsecops.yml`（blob `686510e3…`）、`go.mod`（`ddc87cb0…`）、`README.md`（`1327044a…`）、`README.en.md`（`e99491b8…`），與已核 patch／PR #38 內容相符。另含 merge commit 本身，共 ahead 2（本體 commit＋merge commit）

run **46582647201**：

| 欄 | 查證值 |
|---|---|
| workflow | `ci-devsecops`（`.github/workflows/ci-devsecops.yml`） |
| event | **`push`** |
| head_branch | **`main`** |
| head_sha | **`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`** |
| status／conclusion | completed／**success** |
| 時間 | created／started 2026-12-01 13:23:53 Asia/Taipei；updated 13:25:57 Asia/Taipei |
| check_suite_id | 125988743061 |

四項 job（皆 `head_sha=90e55d61…`，conclusion＝success）：

| Job | id | 開始 | 結束 |
|---|---|---|---|
| secrets-gitleaks | 142420762965 | 13:23:56 | 13:24:02 |
| sast-gosec | 142420763246 | 13:23:56 | 13:25:57 |
| sca-govulncheck | 142420763299 | 13:23:57 | 13:24:41 |
| unit-test | 142420763324 | 13:23:57 | 13:25:15 |

三個 Go job：步驟 3 setup-go、步驟 4「Assert Go toolchain is go1.27.4 (SCR-053)」皆 success；gitleaks **無**該斷言。unit-test 含 `-race` JSON、ENG-011 步驟 success、已上傳 artifact。

Artifact API：名稱 `go-test-json`，id **15454414374**，size 16036，expired=false，官方 digest **`sha256:084942f65387f7dc2a581e2ee702c3411e593f5ca94b1aa9edccf1c3aea0ee14`**（與 unit-test log 上傳列相同），屬本 run、head_sha＝`90e55d61`。未驗證下載 **HTTP 401**。MCP 無 artifact 工具。**L7 計數待證**（見 §3）。

三個 Go job 的 checkout／`git log -1` 均為 `90e55d61…`。

---

## 2. CI log 原文（run 46582647201）

四份 log 以 cursor-github MCP `get_job_logs` 取得，去圍欄後存於 `logs/`。未驗證 API 抓 log 先前為 403，本輪直接用 MCP。

四 job 皆為 Operating System **Ubuntu 26.04.1 LTS**，Runner Image **ubuntu-26.04**，Image Version **20261122.9.1**（與 15 號 O1、PR #38 run 相同量級；本 PR 未改 `runs-on: ubuntu-latest`）。

三個 Go job log 皆有：

- `Setup go version spec 1.27.4`
- `go version go1.27.4 linux/amd64`
- setup-go 環境輸出 `GOTOOLCHAIN='local'`、`GOVERSION='go1.27.4'`、`GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'`（`'auto'`＝0）
- 斷言步驟 success，並印出 `go env GOVERSION=go1.27.4`
- L1 指定 QA-S5 字樣 0 命中；L3 指定 `switching to go`／`downloading go1.` 計數 **0**

**L2（只記錄）**：三個 Go job cache key 皆為 `setup-go-Linux-x64-ubuntu26-go-1.27.4-fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`。雜湊段與預期 `fa608eb4…685b` 相符；前綴仍為 `ubuntu26`（15 號已判斷，轉品保，不作判定）。sca-govulncheck 寫入該 key；另兩 job 出現 cache reserve 競爭，不影響判定。

**L4**：`mod	github.com/securego/gosec/v2	v2.30.0	h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`，且有 `gosec h1 OK`。安裝 `@v2.30.0`。

**L5**：命令列仍為 `-fmt=text -no-fail=false -severity=high -tests ./...`。Summary：**Files 57／Lines 7485／Nosec 0／Issues 0**，與基準及 PR #38 run 相同；步驟 success。

**L6**：只看「Run govulncheck」：`govulncheck ./...` 後 **`No vulnerabilities found.` 恰 1 次**；`This scan also found`＝0；**無 GO-2026-6859**；`Vulnerability #`＝0；安裝 `@v1.8.0`；步驟 success。此為 **push** 事件，dependency-review 未跑（符合 PR-only），不代替 L6。

**L7（部分可見、計數待證）**：同 job L1 為 go1.27.4；指令 `go test -race -json ./...`；步驟 success；log 有 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress (0.06s)`；上傳 artifact 15454414374、log 內 SHA256 digest 與 API 官方 digest 相符。JSON 本體未取得（401），故 **pass＝181／0 fail／0 skip／TestCT_* 14 不得寫 PASS**。請維運或持有權限者（可比照 16 號：由已登入的 `gh` 下載 zip，安全部再以官方 digest `sha256:084942f6…ee14` 獨立驗證）提供可對照該 digest 的複本。

本機輔證（commit `90e55d61`，官方 go1.27.4＋`GOTOOLCHAIN=local`，約 2026-12-01 13:29:38–13:29:43 Asia/Taipei）：`go test -race -count=1 -json ./...` exit 0，Test 層級 **pass 181／fail 0／skip 0**，TestCT_* **14**（套件 `internal/ports` skip 不計入 L7）。因 merge 與 PR head tree 相同，此結果與 16 號對 `97033905` 的輔證一致。**仍不得代替 CI artifact。**

**L8**：三個 Go job 皆有指定名稱斷言、位於 setup-go 之後、success、`go env GOVERSION=go1.27.4`；setup-go 為 `GOTOOLCHAIN='local'`；gitleaks 無此步驟。secrets-gitleaks log 中 `ci/CR-006-go-1.27.3` 為遠端分支名，不在 L1 範圍。

---

## 3. 逐項判定

### 3.1 S3／L1～L8（本 main push run）

| # | 判定 | 說明 |
|---|---|---|
| **S3**（39 號原文：四綠、log 為 go1.27.4、GOTOOLCHAIN=local 生效、無默默下載其他工具鏈） | **PASS** | 見 §1～§2 |
| L1 | **PASS** | 三個 Go job log 原文 |
| L2 | **記錄（不作判定）** | ubuntu26 前綴；雜湊段相符。延續 15 號 O1 |
| L3 | **PASS** | 指定 grep＝0 |
| L4 | **PASS** | v2.30.0 指定 h1 與 `gosec h1 OK` |
| L5 | **PASS** | 57／7485／0／0，命令列未改 |
| L6 | **PASS** | 無 GO-2026-6859、`No vulnerabilities found.`＝1、無其他發現 |
| L7 | **待證** | artifact 15454414374 官方 digest 已記錄，本體未下載；本機輔證 181／0／0、TestCT_* 14 不得代替 |
| L8 | **PASS** | 斷言步驟與 `GOTOOLCHAIN='local'` |

### 3.2 S4、S5、S6、S8、S9

| # | 判定 | 說明 |
|---|---|---|
| **S4** | **待後續** | 查證時無 `canary/cr007-g404-red`（亦無其他 canary 分支）。**觸發**：維運於**使用者本人核准**（須綁定當時完整 SHA 的原話；轉述無效）之後，以既有樣本推該分支或使用 workflow_dispatch；合併後 7 日內，即最遲約 **2026-12-08 13:23:50 Asia/Taipei**。預期 sast-gosec 紅燈（G404 HIGH、Issues 1、exit 1），取證後刪分支。安全部覆核。本號不構成推送核准 |
| **S5**（文件；建議） | **部分完成／其餘待後續** | README.md／README.en.md 第 16 行釘版句已在 main。現行 03 號仍為 **v0.3.11**（最後更新 2026-11-03），§2 Go toolchain 列仍為 **1.27.3**；01-ci-pipeline 現行檔內容 **v0.2.4**，§2.1 現行列仍為 CR-006 的 **1.27.3**。建議在 **S3 已成立之後即可**改 03 §2 與 01 §2.1 為 1.27.4，並註明 SCR-053 已由 CR-007 執行；依 15 號併註 `ubuntu-latest` 會隨 GitHub 滾動、快取 key 前綴隨之變、L2 只記錄。等 S4 再改亦接受。負責：安全部（03）、維運（01） |
| **S6** | **待後續** | 現行 `docs/09-cicd-env/07-g5-deploy-checklist-v0.1.md`（2026-10-22）未檢出「正式建置用 Go 與 CI 相同（1.27.4）」或 1.27.3 釘版句。**觸發**：維運於 **G5 前**更新清單並附證據。非本 run 缺陷 |
| **S8** | **待後續** | PR **#37 仍 open**、未合併；head 仍為 `80bac18a9ce721cc6303194bbbd0e7a3b90adebe`（`test/ENG-020-405-allow-header`），相對新 main **diverged**（ahead 2、behind 2）；唯一變更檔仍是 `internal/httpapi/method_not_allowed_test.go`。API 所載 base sha 仍為舊 main `00fedc2d`。該 head 的 check-runs（2026-11-19）：sast-gosec／gitleaks／unit-test success，**sca-govulncheck failure**（舊工具鏈／GO-2026-6859 情境，舊綠／紅燈皆不得用於合併）。**觸發**：研發／總協調在 CR-007 已進 main（現已成立）之後，以**一般 merge**（不 rebase）把 `90e55d61` 同步進 #37，**重取四綠**；禁止使用 run 44481880764。若同步後 head 相對「main＋原測試改動」尚有別的差異，先送安全部重核 |
| **S9** | **部分完成／其餘待後續** | S2（16 號）與本號 S3 均已證實 `GOTOOLCHAIN: local`。SCR-053 可於後續文件結案，不得只改註解 |

---

## 4. GO-2026-6859 在 main 是否已關閉

**是（就本 run 的 govulncheck 而言）。** main `90e55d61` 的 sca-govulncheck「Run govulncheck」為 `No vulnerabilities found.`，無 GO-2026-6859，執行中工具鏈為 go1.27.4。修補已在期限 **2026-12-11** 之前進入 main（合併 2026-12-01 13:23:50 Asia/Taipei）。此關閉指 CI 對該漏洞的偵測結果；S4 金絲雀、S6／文件更新不改變本項事實。若日後工具鏈被回滾或 govulncheck 再現該 ID，本判斷失效。

---

## 5. 發現項（嚴重度）

| ID | 嚴重度 | 內容 |
|---|---|---|
| F1 | **記錄／資訊** | L2 cache key 前綴 ubuntu26（同 15 號 O1）。不作判定 |
| F2 | **待證** | 本 run 之 L7 artifact 15454414374 未下載；計數不得寫 PASS |
| F3 | **待後續／文件落差** | 03 號 v0.3.11、01-ci-pipeline v0.2.4 仍寫 1.27.3；建議於 S3 後更新，並納入 O1 註記 |
| F4 | **待後續** | S4 金絲雀尚未啟動；須使用者核准後方可推送 |
| F5 | **待後續** | S6 G5 清單尚未寫明正式建置 Go＝1.27.4 |
| F6 | **待後續** | PR #37 尚未以 merge 同步新 main；現 head 相對 main 分叉，且 sca-govulncheck 仍為舊 failure |
| F7 | **無必改** | 本 merge 範圍與已核 patch 相符；本 run 未發現須回滾或緊急變更的安全缺陷 |

---

## 6. 結論

在綁定 merge `90e55d61aea20d0a6eb021872ae8557a6c6b84ae` 與 run **46582647201**（event=push、branch=main、`head_sha` 相同）的範圍內：

- **S3：PASS。** 四項全綠，log 為 go1.27.4，`GOTOOLCHAIN=local` 生效。
- L1、L3、L4、L5、L6、L8：**PASS**。L2：記錄。**L7：待證**（artifact 未取得）。因此「CR §5.1 之 L1～L8 全部成立」尚不能無條件宣稱；S3 之 39 號原文條件已滿足。
- **S4、S6、S8：待後續**（觸發方與時點見 §3.2）。S5 文件更新建議現在即可進行。S9 可於後續文件結案 SCR-053。
- **GO-2026-6859 在 main 已關閉**（本 run govulncheck），早於 2026-12-11。

本意見僅是安全部對合併後那一半的結論，**不是**金絲雀或 PR #37 的核准。合併已發生；後續動作仍由使用者本人決定，轉述不得取代。

---

## 7. 待證與待後續清單

**待證（本 run，安全部未能取得）：**

1. L7：artifact 15454414374（`go-test-json`，官方 digest `sha256:084942f65387f7dc2a581e2ee702c3411e593f5ca94b1aa9edccf1c3aea0ee14`）之 Test 層級 0 fail、0 skip、pass＝181、TestCT_* 14。提供方可為維運或持有 Actions 讀取權限者；程序可比照 16 號（`gh` 下載 zip，安全部以官方 digest 驗證）。

**待後續（尚未發生，不阻擋本號對 S3 的判定）：**

1. S4 G404 金絲雀：使用者核准後由維運觸發，最遲約 2026-12-08 13:23:50 Asia/Taipei；安全部覆核。
2. S5：03 號 §2、01-ci-pipeline §2.1 改 1.27.4，並註記 SCR-053 與 15 號 O1。
3. S6：G5 部署清單改為正式建置 Go＝CI 1.27.4，G5 前由維運完成。
4. S8：PR #37 以一般 merge 同步 `90e55d61` 後重取四綠；舊 checks 不得用於合併。
5. S9：於文件中結案 SCR-053。

---

## 8. 失效條款

本結論在下列任一情形立即失效，須對當時 main 先端／run 重做：

1. `refs/heads/main` 不再是 `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`。
2. 對同一 sha 重跑，新 run 的 conclusion、任一 required job 或 L1～L8（含日後補得之 L7）與 run 46582647201 所載不同。
3. 補提供之 L7 artifact 無法對照官方 digest `sha256:084942f6…ee14`，或其計數不符 L7。
4. 本證據目錄已列入 SHA256SUMS 的檔案被改寫，或 main 樹相對已核 4 檔內容被改動。
5. 四項 required checks 或 ruleset 被改弱，或工具鏈被回滾以致 GO-2026-6859 再現。

---

## 9. 既有證據目錄

本輪**只新增**本目錄，未改寫既有證據目錄或其 SUMS。出具時核對：

- `evidence/pr38-97033905/SHA256SUMS` 預期 `f8bbd02dcb59a0a327622cd17e25cf10814b66b663c150267e15abb40694a589`
- `evidence/pr38-97033905/SHA256SUMS.addendum` 預期 `20ed4850a2b2885119ddf3e2b58703f5d8951c4f70199298382971b020ea6580`
- 以及 cr-007-review、cr-007-review-v0.2（含 addendum）、cr-007-review-v0.4、go-2026-6859 之既有 SUMS

核對結果見出具後驗證步驟（須雜湊不變且 `sha256sum -c` OK）。
