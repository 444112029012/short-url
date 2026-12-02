# 19 號：安全部對 PR #37 同步後新 head（`158d22f1`、run 46590572090）之書面結論

- **編號**：19 號（安全部對 PR #37 依 39 號 v0.4 §8 **S8** 同步後重核之書面）
- **性質**：安全部只讀審查意見。本文件**不是**推送、開 PR、合併或金絲雀核准。合併由使用者本人決定，轉述不得取代。
- **出具**：安全部
- **出具時間**：2026-12-01 14:37:01 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 14:30 Grok Bot 轉述，記為 **relayed**；14:35 追加要求：於本號判定品保 QA-5／L5 的 Files／Lines 差異。轉述值均已獨立查證，非照抄。
- **適用意見**：39 號現行檔（內容 v0.4）sha256 `72f1e10fe3b9376518fb9bd63c70dec4829135060c7e4b14e220b107c5902b0f`
- **前置書面**：17／18 號（CR-007 合併後 main `90e55d61`、run 46582647201；18 號已將該 main 之 L7 結為 PASS）。本號只新增本目錄，不改寫 14～18 號正文或其 SUMS，亦不改 03／39 號或 README。
- **品保對照（只讀）**：`/workspace/rebuild/cr-007-qa/QA-PR37-R1-head-158d22f1-run46590572090-2026-12-01.md`，自算 sha256 `59580ce6eb3d0a6c0c926a0b8ca0997929871761649b62740f8b5fbc04569387`（與宣稱 `59580ce6…` 相符）。未改該檔。
- **本檔雜湊**：見同目錄 `SHA256SUMS`。

本輪只放本機，未 commit，未在 GitHub 留言／review／approve／merge／push。未改其他部門檔案。未寫 exploit。

綁定：

| 欄 | 查證值 |
|---|---|
| PR | [#37](https://github.com/444112029012/short-url/pull/37)（open，未合併；title：test: 新增 UT-HR-405-ALLOW 驗證 405 Allow 標頭 (ENG-020)） |
| head | `158d22f17be9b9ff813c70ebd96800bbd617c343`（`test/ENG-020-405-allow-header`） |
| base／main | `90e55d61aea20d0a6eb021872ae8557a6c6b84ae` |
| run | **46590572090**（`ci-devsecops`，event＝`pull_request`，conclusion＝success） |
| run.head_sha | **`158d22f17be9b9ff813c70ebd96800bbd617c343`**（與 head 相符） |

---

## 0. S8 應有的證據（依 39 號與 CR-007 v0.4）

39 號 §8 S8 原文：PR #37 等 CR-007 進 main 後再合。同步 main 用一般 merge，不 rebase（D-10）。同步後須重取四綠；舊 run 44481880764 不得用於合併。若新 head 相對「main＋原測試改動」還有別的差異，須先送安全部重核。時點：PR #37 合併前。

| 條件 | 本輪應核對 |
|---|---|
| CR-007 已進 main | `refs/heads/main`＝`90e55d61…`（17／18 號已取證） |
| 以一般 merge 同步、不 rebase | 新 head 為雙親 merge；舊 head `80bac18a` 為祖先；無改寫歷史 |
| 重取四綠 | 新 run（非 44481880764）四項 required checks 全綠；三個 Go job 為 go1.27.4、`GOTOOLCHAIN=local`；`sca-govulncheck` 轉綠、無 GO-2026-6859 |
| 「main＋原測試改動」以外的差異 | 若有，安全部重核；若無，記錄並審查既有測試改動是否仍可接受 |
| 相關但不構成本號 S8 完成條件 | S4 金絲雀、S5 文件、S6 G5 清單、S9 結案 SCR-053：仍為待後續 |

---

## 1. 獨立查證：PR 狀態、同步 merge、diff、ruleset

`git ls-remote`（2026-12-01 14:31:20 與 14:36:10 Asia/Taipei，兩次相同）：

- `refs/heads/main`＝`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（**未再前進**）
- `refs/heads/test/ENG-020-405-allow-header`＝`refs/pull/37/head`＝`158d22f17be9b9ff813c70ebd96800bbd617c343`
- `refs/pull/37/merge`＝`8aeccd756d6b09980d9737f383a5fb7a65cd6715`

未驗證 API `GET /repos/…/pulls/37`（HTTP 200）：

- `state=open`，`merged=false`，`draft=false`，`mergeable=true`，`mergeable_state=clean`
- head sha／ref 與上表相符；**base sha 已改為** `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（`main`）
- `changed_files=1`，`commits=3`，additions 69／deletions 0
- `created_at`＝2026-11-04 13:21:42 Asia/Taipei；`updated_at`＝2026-12-01 14:27:22 Asia/Taipei
- API `merge_commit_sha`＝`8aeccd75…`（此為 GitHub 預覽 merge ref，**不是**已合併進 main；main 仍為 `90e55d61`）

head commit（`GET /commits/158d22f1…` 與本機物件）：

- **parents**＝`80bac18a9ce721cc6303194bbbd0e7a3b90adebe`、`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（兩個 parent，一般 merge，非 rebase／squash 單親）
- 訊息：`Merge branch 'main' into test/ENG-020-405-allow-header`（含 `SEC-010 ENG-020`）
- **tree**＝`9a1ee6cb54eb6586e5667a401eec8059a6c8076e`
- `git merge-base --is-ancestor`：`80bac18a` **是** `158d22f1` 的祖先；`90e55d61` 亦是。merge-base(`80bac18a`,`90e55d61`)＝`00fedc2d131b58e23961df6f410776fc39dd280f`（舊 base，符合 D-10「用 merge 同步、不改寫舊 head」）

衝突解決／額外變更：

- 合併結果樹中，**沒有**任何路徑的 blob 不等於兩個 parent 之一（unique blob 數＝0；亦無「只在 merge、不在任一父」的路徑）
- 相對 base `90e55d61`（compare API 與本機 `git diff`）：**只新增** `internal/httpapi/method_not_allowed_test.go`（status＝added，blob `914b66e335a825947f78ea7b4e86aa23ae162754`，+69／−0）。**未**改 `.github/workflows/ci-devsecops.yml`、`go.mod`、`go.sum`、兩個 README，亦無生產程式碼變更
- 相對舊 head `80bac18a`：只出現 CR-007 已核的 4 檔（workflow、`go.mod`、`README.md`、`README.en.md`），blob 與 main 上已核內容相同；測試檔 blob 在 `80bac18a` 與 `158d22f1` **相同**（`914b66e3…2754`）
- 結論：新 head＝「新 main＋原測試改動」，**沒有**同步時額外夾帶；S8「若有別的差異須先送安全部重核」之條件**不成立**（仍對測試檔本身做安全審查，見 §2）

ahead／behind：相對 `90e55d61` 為 ahead 3、behind 0（兩個原測試 commit `2921d698`、`80bac18a`，加上本 merge）。

Ruleset（未驗證 API，HTTP 200）：

- `main-required-checks`（id 24629805）active；`updated_at`＝2026-10-07T06:33:28.486Z，**本輪未變**。required checks：`sca-govulncheck`、`sast-gosec`、`secrets-gitleaks`、`unit-test`；`strict_required_status_checks_policy=true`
- `main-pr-review`（id 24629854）active；`updated_at`＝2026-10-22T05:05:58.537Z，**本輪未變**。`required_approving_review_count=1`，`require_last_push_approval=true`
- 未查到本輪有放寬門檻、關閉 required check 或改弱 ruleset。允許的 merge 方法清單仍含 rebase，此為既有設定，非本 PR 引入；本同步實際採用一般 merge，符合 D-10

與 Grok Bot 宣稱比對：head、一般 merge、雙親、base `90e55d61`、相對 base 只改該測試檔、run 46590572090 四項全綠且 `sca-govulncheck` 轉綠，**均相符**。

---

## 2. 安全程式碼審查（`method_not_allowed_test.go`）

範圍：相對 `90e55d61` 的完整 diff 僅此測試檔；內容與舊 PR #37 head `80bac18a` 的 blob **位元組相同**（sha256 `4c23a50fec2d2ca87d304a015fcf169087a560135e8a098e74ba799b4a1ddec2`；69 行，UTF-8，結尾有換行，無 CRLF）。複本存於 `src/method_not_allowed_test.go`。

風險等級：**一般**（只新增外部測試套件 `httpapi_test` 的測試，不改生產程式碼、workflow、go.mod／go.sum 或相依）。

審查要點（secure-code-review 精神，對測試碼）：

- **不斷言弱化**。相對更早的 `2921d698`（審查部 2026-11-04 紀錄之當時 head），`80bac18a` 已補上：`QUERY /health` 案例（覆蓋 chi v5.3.0 對未知方法不回 Allow 的缺漏）、`len(Values("Allow"))==1`、405 主體為空、`Content-Type` 不得出現。本次 blob 即該加強後版本，沒有再改弱
- **無外部連線**。使用 `httptest.NewRecorder`／`httptest.NewRequest` 與既有 `newServer(t)`，請求本體為 `nil`，無 net dial、無 URL 由測試輸入帶出
- **無機密、無新依賴**。測試中無硬編碼密碼、金鑰或連線字串；本 PR 不改 go.mod／go.sum
- **有覆蓋方法限制的安全行為**：對已註冊路徑以未註冊方法請求，斷言 405、Allow 集合恰好為已註冊方法、無重複、單一行、空主體、無 Content-Type，並呼叫既有 `assertBaselineHeaders`。案例含 `/health`（靜態路由與 `/{shortCode}` 重疊，POST／QUERY／PUT）、建立路由、stats、redirect

先前紀錄：

- 本機 `/workspace/review-PR37-2026-11-04.md` 是**審查部**對 head `2921d698` 的退回紀錄（sha256 `a997d6d1c24b068e7d46b2188665a123ee94cd6a4e9168ef44ad071e4e031c00`），其中記載當時前置「安全 —（純測試檔，不涉及安全面）」。該結論的「純測試、無生產面變更」對**本測試檔**仍適用；其 R2（缺 QUERY 與空主體／Content-Type）已由後續 `80bac18a` 補上，本 head 內容與之相同
- 安全部其後在 CR-007／GO-2026-6859 脈絡對舊 head `80bac18a` 的紅燈，是**工具鏈**問題，不是此測試引入的。本同步後 SCA 已轉綠（見 §3）
- 審查部 R1（品保書面）與規格符合性結案，不由本號取代。品保 R1 已另出書面（見文首 sha256）；安全部本號只處理安全面與 S8／L 條件

發現項：無嚴重／高／中。不阻擋。

---

## 3. CI：run 46590572090

未驗證 API `GET /actions/runs/46590572090` 與 `/jobs`、`/artifacts`（HTTP 200）：

| 欄 | 查證值 |
|---|---|
| workflow | `ci-devsecops`（`.github/workflows/ci-devsecops.yml`） |
| event | **`pull_request`** |
| head_branch | `test/ENG-020-405-allow-header` |
| head_sha | **`158d22f17be9b9ff813c70ebd96800bbd617c343`** |
| status／conclusion | completed／**success** |
| 時間 | created／started 2026-12-01 14:27:26 Asia/Taipei；updated 14:29:14 Asia/Taipei |
| check_suite_id | 126009488726 |

四項 job（皆 `head_sha=158d22f1…`，conclusion＝success）：

| Job | id | 開始 | 結束 |
|---|---|---|---|
| sast-gosec | 142447118165 | 14:27:29 | 14:29:13 |
| unit-test | 142447118614 | 14:27:30 | 14:28:47 |
| sca-govulncheck | 142447118626 | 14:27:29 | 14:27:41 |
| secrets-gitleaks | 142447118784 | 14:27:30 | 14:27:37 |

三個 Go job：步驟「Run actions/setup-go@40f1582b…」「Assert Go toolchain is go1.27.4 (SCR-053)」皆 success。unit-test 另有 `go test (-race, JSON)`、ENG-011 步驟、Upload test results 皆 success。

Checkout：四份 log 皆 checkout GitHub 預覽 merge `8aeccd756d6b09980d9737f383a5fb7a65cd6715`（訊息 `Merge 158d22f1… into 90e55d61…`）。該 commit 的 parents 為 `90e55d61`、`158d22f1`，**tree＝`9a1ee6cb54eb6586e5667a401eec8059a6c8076e`，與 PR head tree 相同**。因此本 run 的掃描／測試結果對該 tree（亦即 head 內容）有效。

四份 log 以 cursor-github MCP `get_job_logs` 取得，去圍欄後存於 `logs/`。四 job 皆為 Operating System **Ubuntu 26.04.1 LTS**，Runner Image **ubuntu-26.04**，Image Version **20261122.9.1**（與 15 號 O1、PR #38／main 近期 run 相同量級）。workflow 仍為 `runs-on: ubuntu-latest`（本 PR 未改）。setup-go 快取 key：`setup-go-Linux-x64-ubuntu26-go-1.27.4-fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`（前綴 ubuntu26，雜湊段與 15 號 O1 相同；四個 Go／非 Go job 中三個 Go job 皆 hit）。

### 3.1 三個 Go job 工具鏈（對照 L1／L8）

三份 log 皆有：`Successfully set up Go version 1.27.4`；`go version go1.27.4 linux/amd64`；setup-go 環境 `GOTOOLCHAIN='local'`、`GOVERSION='go1.27.4'`；斷言步驟印出 `go env GOVERSION=go1.27.4` 且步驟 success。**未出現** `switching to go` 或 `downloading go1.`。**PASS**。

### 3.2 sast-gosec（L4／L5，L5 細節見 §5）

- 安裝：`go install github.com/securego/gosec/v2/cmd/gosec@v2.30.0`
- `go version -m`：`mod github.com/securego/gosec/v2 v2.30.0 h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`，步驟印出 `gosec h1 OK`
- 命令列仍為 `"$(go env GOPATH)/bin/gosec" -fmt=text -no-fail=false -severity=high -tests ./...`
- Summary（自本 run log 原文，步驟 success）：**Files 58／Lines 7554／Nosec 0／Issues 0**。相對 main 基準 57／7485 為 +1 檔、+69 行，見 §5
- **L4 PASS**；**L5 PASS**（Issues／Nosec 為 0，Files／Lines 差異已完全解釋）

### 3.3 sca-govulncheck（L6）

- 安裝步驟指令：`go install golang.org/x/vuln/cmd/govulncheck@v1.8.0`，步驟 success。本 run log **未出現** `go: downloading golang.org/x/vuln v1.8.0`（job 僅約 12 秒，符合模組快取命中）；log 中無另附二進位 `go version -m`。版本主張以安裝 pin `@v1.8.0` 與步驟成功為準
- `govulncheck ./...` 輸出 **`No vulnerabilities found.` 恰 1 次**；**未出現** `GO-2026-6859`；未出現 `This scan also found`；步驟 success
- 同 job 之 dependency-review：compare API HTTP 200，未偵測 critical 或以上、無 denied packages。依 CR，**不用**它代替 L6
- 相對舊 PR #37 run 44481880764（SCA 紅、GO-2026-6859），本 run **已轉綠**。**L6 PASS**

### 3.4 secrets-gitleaks

安裝 gitleaks **8.21.2**（checksum 列 OK）；`gitleaks detect --source . --verbose --exit-code 1` 輸出 `no leaks found`；步驟 success。**PASS**。

### 3.5 unit-test 與 L7

- 指令含 `go test -race -json ./...`；ENG-011 步驟 log 有 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress`；步驟 success。log 中無 `DATA RACE`（JSON 詳情在 artifact，本 log 把 json tee 後 stdout 導向 `/dev/null`，故**不能**從 log 得出 pass 數）
- Artifact API：名稱 `go-test-json`，id **15458303885**，size_in_bytes 16689，expired=false，屬本 run、head_sha＝`158d22f1…`。官方 digest **`sha256:e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43`**（與 unit-test log 上傳列「SHA256 digest of uploaded artifact zip is e5c8bde1…3e43」、Artifact ID 15458303885 相符）
- 未驗證下載 **HTTP 401**（`Requires authentication`）。MCP 無 artifact 下載工具。**L7 計數標為待證**，不得寫 PASS
- 請 Grok Bot **比照 16／18 號**，以使用者已登入的 `gh` 唯讀下載 artifact 15458303885 至獨立目錄；安全部將以官方 digest `sha256:e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43` 自行驗證後再結 L7
- 品保 R1 宣稱已解析該 artifact 為 pass 189／fail 0／skip 0、TestCT_* 14、名稱指紋 `adbb2e22…62ae`。此與本機輔證（§4）數字相符，但**不能**代替安全部對官方 digest 的獨立解壓驗證

L2（紀錄）：runner ubuntu-26.04／20261122.9.1，快取 key 如上；與 15 號 O1 一致，非本 PR 引入，不阻擋。

L3：workflow 本體來自已合併之 CR-007（相對 main 未改 workflow）。本 run 行為與之相符。

---

## 4. 本機輔證（非 CI，不得代替 L7）

在 detached worktree `158d22f17be9b9ff813c70ebd96800bbd617c343`，官方樹 go1.27.4（`/workspace/sec-go1274/toolchains/go1.27.4`），`GOTOOLCHAIN=local`，時間 2026-12-01 14:34:26–14:35:14 Asia/Taipei：

| 項目 | 結果 |
|---|---|
| `go env GOVERSION`／`GOTOOLCHAIN` | `go1.27.4`／`local` |
| `CGO_ENABLED=1 go test -race -count=1 -json ./...` | exit 0；Test 層級（含子測試）**pass 189／fail 0／skip 0**（頂層 107、子測試 82） |
| 相對 main L7 口徑 181 | 恰多 8 筆，皆為 `TestUTHR405Allow` 及其 7 個子測試；去掉這 8 筆後名稱指紋 **`fbf1bb17009407486524e1af85ea13dbe32194a810f76c133d04ddb377718b59`**（與 main `90e55d61`／CR v0.4 L7 相同）；含新測試之指紋 `adbb2e22bbbcd5f3b27103e7e0ee68e99f43122c16477eb920272b9d66fd62ae` |
| TestCT_* | 含子測試 pass 14（頂層 6），與 main 相同 |
| ENG-011 | `TestENG011_PerSourceIsolationByPeerAddress` pass |
| DATA RACE | 0 列 |
| 套件層級 | pass 10、skip 1（`internal/ports`，無測試檔，與既有樹相同） |
| gosec v2.30.0（h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`，命令列與 CI 相同） | exit 0；Summary **58／7554／0／0**；log 有檢查 `method_not_allowed_test.go` |
| govulncheck v1.8.0（已核 h1 `h1:clG4qBU6zH5VKjti8n5j8BBuYzoSha392xXMkXS351U=`） | exit 0；`No vulnerabilities found.` |

證據：`local-aux/`。標明為本機輔證，**不等於** CI 實測，**不能**把 L7 改寫為 PASS。

---

## 5. QA-5／L5 差異判定

本節回應品保 R1 將 L5 Files／Lines 差異轉安全部判定之要求（QA-CR007-5／QA-5：任何增減都須記錄並轉安全部）。

### 5.1 獨立取證

1. **本 run sast-gosec log**（job 142447118165，「Run gosec」步驟，不採轉述）：

```
Summary:
  Gosec  : dev
  Files  : 58
  Lines  : 7554
  Nosec  : 0
  Issues : 0
```

命令列仍為 `-fmt=text -no-fail=false -severity=high -tests ./...`。log 含對 `method_not_allowed_test.go` 的檢查紀錄。步驟 success。

2. **merge-base 基準**（main `90e55d61`、push run 46582647201，17 號已自該 run log 取證）：**Files 57／Lines 7485／Nosec 0／Issues 0**。差值＝**+1 檔、+69 行**；Issues／Nosec 不變。

3. **相對 base 的 diff**：只有 `internal/httpapi/method_not_allowed_test.go` 新增（compare API、`git diff --name-only`、`git diff --numstat` 皆為 `69  0  internal/httpapi/method_not_allowed_test.go`）。無其他 `.go` 或非測試檔變更。

4. **該檔在 `158d22f1` 的行數**（worktree、證據複本、blob `914b66e3…` 三種來源一致）：

   - 位元組 2757，UTF-8，以 `\n` 結尾，無 CRLF
   - 換行數（`wc -l` 口徑）＝**69**；`splitlines()`＝69
   - 空行 2、僅註解 7、其餘非空 60
   - sha256 `4c23a50fec2d2ca87d304a015fcf169087a560135e8a098e74ba799b4a1ddec2`

5. **gosec Lines 計法與差值對照**：基準 7485＋本檔 69＝**7554**，與 Summary 的 Lines **恰好相等**。若 gosec 只計非空或只計非註解行，差值應為 67 或 60，不會是 69。因此，就本檔而言，gosec 的 Lines 與檔案實際換行數（`wc -l`／git numstat 新增行）一致，即把測試檔的全部 69 行計入（含註解與空行）。本機以同一 pin 的 gosec v2.30.0 對同一棵樹重跑，Summary 同為 58／7554／0／0，並確認該檔在掃描清單中。Files 57＋1＝58，與只新增一個被 `-tests` 掃到的測試檔相符。

### 5.2 判定

- **差異是否完全由新測試檔解釋**：**是。** +1 檔、+69 行可完全由 `internal/httpapi/method_not_allowed_test.go` 的新增解釋，沒有未解釋的 Files／Lines 殘差，也沒有其他檔案變動。
- **Issues 0、Nosec 0 是否判 L5 PASS**：**是。** 依 CR v0.4 L5／QA-CR007-5，硬條件是 Issues 0、Nosec 0、exit 0；Files／Lines 與基準的差異必須記錄並由安全部判定。本差異屬預期（命令列含 `-tests`，新增測試檔會進入掃描範圍；CR 原文亦預告若 #37 導致測試檔進 main，Files 會到 58、Lines 會增加）。**L5 判定為 PASS**（差異已解釋，非門檻放寬）。
- 與品保 R1「通過（差異已解釋）」**一致**。本結論以本 run log 與本機行數／diff 獨立算出，非照抄。

### 5.3 L5 基準建議

- **不應再把 57／7485 當成不可變的固定檔數／行數。** 該數字是某一 merge-base（先是 run 41777183872，其後 main `90e55d61` 的 run 46582647201 仍為 57／7485）的記錄用基準。判定重點始終是 **Issues 0、Nosec 0、exit 0**；Files／Lines 若與當時基準不同，必須能由當次 diff 解釋，並留下紀錄。
- **PR #37 合併後**，應以**合併後 main 的 push run** 之 gosec Summary 作為後續 PR 的新 L5 記錄基準（預期仍接近 58／7554／0／0，但以當時 run log 為準，不得預填）。
- **是否更新 03 號、01-ci-pipeline 或其他文件中的基準寫法**：列為**後續項**，不阻擋本 PR 的安全意見；建議與 S5（03／01 改 1.27.4 與 15 號 O1 註記）一併處理，不必為此單開阻擋項。

---

## 6. 逐項結果

| 項 | 結果 | 說明 |
|---|---|---|
| PR #37 狀態／head／base | **PASS** | open、未合併；head `158d22f1`；base／main `90e55d61`（ls-remote 未再前進） |
| 一般 merge、D-10、舊 head 為祖先 | **PASS** | 雙親為 `80bac18a` 與 `90e55d61`；非 rebase；無衝突解出的額外 blob |
| 相對 base 只改測試檔 | **PASS** | 僅 `method_not_allowed_test.go` +69；未碰 workflow、go.mod、go.sum、生產程式碼 |
| ruleset 未改弱 | **PASS**（就未驗證 API 可見範圍） | 兩條 ruleset 仍 active，`updated_at` 未變，四項 required checks 與 strict 仍在 |
| 安全程式碼審查 | **PASS** | 斷言加強而非弱化；無外連／機密／新依賴；覆蓋 405／Allow 安全行為 |
| L1／L8 工具鏈與斷言 | **PASS** | 三個 Go job：go1.27.4、`GOTOOLCHAIN='local'`、斷言 success；無切鏈 |
| L4 gosec 版本與 h1 | **PASS** | v2.30.0，h1 相符並印 `gosec h1 OK` |
| L5 gosec Summary | **PASS** | Issues 0、Nosec 0；58／7554 相對 57／7485 的 +1／+69 已由新測試檔完全解釋（§5） |
| L6 govulncheck | **PASS** | `No vulnerabilities found.`；無 GO-2026-6859；安裝 pin v1.8.0；sca 已轉綠 |
| gitleaks | **PASS** | 8.21.2，`no leaks found` |
| unit-test job／`-race`／ENG-011 | **PASS**（就 log 可見項） | job success，指令含 `-race`，ENG-011 PASS |
| L7 測試數（CI artifact） | **待證** | 官方 digest 已取得；下載 401。本機輔證 189／0／0，不得代替 |
| S8 同步與重取四綠 | **PASS**（就本 head／本 run） | 見 §7；PR 本身尚未合併 |
| S4／S5／S6／S9 | **待後續** | 不阻擋本號對 S8 同步條件的判定 |
| GO-2026-6859 在本 head | **PASS**（本 run／本機輔證皆未再現） | 期限仍為建議最遲 2026-12-11；main 側已由 17／18 號關閉 |

---

## 7. 發現項

| ID | 嚴重度 | 說明 | 狀態 |
|---|---|---|---|
| F1 | 資訊 | L7：CI `go-test-json` artifact 15458303885 官方 digest `sha256:e5c8bde1…3e43` 已核對，但未驗證下載 401，計數待證。請 Grok Bot 比照 16／18 號以使用者 `gh` 下載，由安全部依 digest 驗證後結案 | 開放（不阻擋「有條件支持」，阻擋「無條件支持」） |
| F2 | 資訊 | L5 Files／Lines 自 57／7485 變 58／7554，已由新增測試檔完全解釋（§5）。建議後續文件勿把檔數／行數寫死 | 已判定；文件更新為後續項 |
| F3 | 資訊 | CI checkout 為 `pull/37/merge` `8aeccd75`；其 tree 與 head `158d22f1` 相同，不影響本結論 | 記錄 |
| F4 | 資訊 | runner 仍為 ubuntu-26.04（15 號 O1），本 PR 未改 `ubuntu-latest`；Node 20 deprecation 警告與近期 run 相同，非本 PR 引入 | 記錄（低風險，已有開放項） |

無嚴重、高、中發現項。無阻擋合併的安全缺陷。

---

## 8. S8 是否完成，與合併結論

**S8 中「CR-007 進 main 後，以一般 merge 同步並重取四綠」**：就 head `158d22f17be9b9ff813c70ebd96800bbd617c343` 與 run **46590572090**，**已完成（PASS）**。舊 run 44481880764 **未**用作本判定依據。新 head 相對「main＋原測試改動」**沒有**額外差異。`sca-govulncheck` 已轉綠。

S8 文義上的「再合」是合併動作本身，**尚未發生**（PR 仍 open）。本號支持的是「在本 head／本 run 仍有效的前提下，安全部對合併的意見」，不是已經合併。

**結論：有條件支持合併 PR #37。**

條件：L7（CI `go-test-json` 計數）仍為待證。其餘已核項（同步方式、diff 範圍、安全審查、四綠、L1／L4／L5／L6／L8、SCA 轉綠）成立。待 L7 以官方 digest 獨立驗證且數字與輔證／L7 口徑相符後，本 head／本 run 的條件即滿足，安全部意見可改為無條件支持（須另出補篇，比照 16／18 號，不改本號正文）。

本意見僅是安全部意見。**合併由使用者本人決定，轉述不得取代。** G404 金絲雀推送仍須使用者本人核准（S4，待後續）。

---

## 9. 失效條款

本結論在下列任一情形立即失效，須對當時 head／run 重做：

1. `refs/pull/37/head` 或分支 `test/ENG-020-405-allow-header` 不再是 `158d22f17be9b9ff813c70ebd96800bbd617c343`。
2. `refs/heads/main` 或 PR base 不再是 `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`。
3. 對同一 sha 重跑，新 run 的 conclusion、任一 required job，或 L1～L8（含日後補得之 L7）與 run 46590572090 所載不同。
4. 補提供之 L7 artifact 無法對照官方 digest `sha256:e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43`，或其計數與 L7 口徑或「181＋8（TestUTHR405Allow）」不符。
5. 本證據目錄已列入 SHA256SUMS 的檔案被改寫，或 head 樹相對「main＋該測試檔」出現額外差異。
6. 四項 required checks 或 ruleset 被改弱，或工具鏈被回滾以致 GO-2026-6859 再現。

---

## 10. 既有證據目錄

本輪**只新增**本目錄，未改寫既有證據目錄或其 SUMS，未改 03／39 號或 README。出具時核對：

- `evidence/pr38-97033905/SHA256SUMS` 預期 `f8bbd02dcb59a0a327622cd17e25cf10814b66b663c150267e15abb40694a589`
- `evidence/pr38-97033905/SHA256SUMS.addendum` 預期 `20ed4850a2b2885119ddf3e2b58703f5d8951c4f70199298382971b020ea6580`
- `evidence/main-90e55d61/SHA256SUMS` 預期 `1a8d67c3886e6426e6e7e436374e94a93d3385b6055b2fc67062bb2af9546851`
- `evidence/main-90e55d61/SHA256SUMS.addendum` 預期 `5be55f8d22cef7d797bac768a58aceb28fe61c886f9a4bfb45d6a4b15d7829a3`
- 以及 cr-007-review、cr-007-review-v0.2（含 addendum）、cr-007-review-v0.4、go-2026-6859 之既有 SUMS
- 39 號現行檔預期 sha256 `72f1e10fe3b9376518fb9bd63c70dec4829135060c7e4b14e220b107c5902b0f`

核對結果見出具後驗證步驟（須雜湊不變且 `sha256sum -c` OK）。
