# 14 號：安全部對 SHORTURL PR #38（CR-007）之合併前書面結論

- **編號**：14 號（安全部書面結論）
- **性質**：安全部只讀審查意見。本文件**不是**合併核准、不是 GitHub review／approve、不是推送或開 PR 的許可，也**不是** G404 金絲雀分支的推送核准。
- **出具**：安全部
- **出具時間**：2026-12-01 12:56:18 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 12:47 Grok Bot 轉述，記為 **relayed**。轉述不得取代使用者本人決定。
- **適用意見**：39 號現行檔（內容 v0.4，檔名依 D-25 仍為 `39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`）sha256 `72f1e10fe3b9376518fb9bd63c70dec4829135060c7e4b14e220b107c5902b0f`
- **適用 CR**：維運部 CR-007 v0.4 正文 sha256 `d4f390e9574bba6cbac3dcf6de44ff254ae45f38a92890d891461e1fa47b9ec6`；維運目錄 SHA256SUMS sha256 `d4c7813a7c92e184d2f3cafc46379e79ce9a9edab9c43d4c8735d20dc37622ff`
- **前置書面**：13 號（對 CR-007 v0.4 的書面確認）sha256 `f9732d8a39f0aa7f14273449c18fdb68c0a7ba69bfcf20c6df91babed40f04db`；該目錄 SHA256SUMS sha256 `beaab0db9777e14bb6dec2605b59614164c906377ce4bc3309acea394665a896`。本文件是對**實際 PR head** 依 39 號 S2／§9 出具的合併前確認，不取代 13 號對 CR 正文的綁定。
- **本檔雜湊**：見同目錄 `SHA256SUMS`（寫入後計算；本檔正文不自嵌自身雜湊）。

---

## 0. 綁定（本結論僅對下列值有效）

| 項目 | 值 |
|---|---|
| 儲存庫 | `https://github.com/444112029012/short-url`（公開） |
| PR | [#38](https://github.com/444112029012/short-url/pull/38) |
| 標題（查證所得） | CR-007: CI 升級 Go 1.27.3 → 1.27.4（GO-2026-6859）＋ GOTOOLCHAIN: local 斷言（SCR-053） |
| PR 狀態（查證時） | open、未合併、非 draft；`mergeable=true`、`mergeable_state=clean` |
| head SHA | `9703390518f25e162a9d2a7d17bd62d5b0bea120` |
| head 分支 | `ci/CR-007-go-1.27.4` |
| base SHA | `00fedc2d131b58e23961df6f410776fc39dd280f` |
| base 分支 | `main` |
| `refs/heads/main` 現值 | `00fedc2d131b58e23961df6f410776fc39dd280f`（查證時未前進） |
| 擬議／已核 patch | sha256 `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e` |
| CI run | **46577913581**（workflow `ci-devsecops`，path `.github/workflows/ci-devsecops.yml`） |
| 該 run 的 `head_sha` | `9703390518f25e162a9d2a7d17bd62d5b0bea120`（與 PR head 相同） |
| 該 run 的 event／status／conclusion | `pull_request`／`completed`／**success** |
| 該 run 時間 | created／started `2026-12-01 12:44:31 Asia/Taipei`；updated `2026-12-01 12:46:15 Asia/Taipei` |
| check_suite_id | 125976375423 |
| `refs/pull/38/merge` | `01855fb2d5190a15b0a7f504e958bc6a383a76e0`（parents：base＋head） |
| head 與 merge 的 tree | 皆為 `3f7ac34d0af979e09b73c8d4c2c893bf45d05942`（相同；此 `pull_request` run 所檢出內容與 head 樹一致） |

head 或 base 任一變動，或對同一 head 重跑之結果與本 run 不同，本結論即失效（見 §11）。

---

## 1. 獨立查證（不得照抄轉述）

下列 Grok Bot 轉述值均已用未驗證 GitHub API、`git ls-remote` 與公開 clone／本機物件獨立核對，**不是**照抄。

| 轉述主張 | 查證方法 | 結果 |
|---|---|---|
| head＝`9703390518f25e162a9d2a7d17bd62d5b0bea120` | `GET /repos/…/pulls/38`；`git ls-remote` 之 `refs/pull/38/head` 與 `refs/heads/ci/CR-007-go-1.27.4` | **相符** |
| base＝`00fedc2d131b58e23961df6f410776fc39dd280f` | 同上 PR API 之 `base.sha` | **相符** |
| main 未前進 | `git ls-remote` `refs/heads/main`（取證時 `2026-12-01 12:54:27` 與複核 `12:53:43`，Asia/Taipei） | **仍為** `00fedc2d…`，未前進 |
| 只改 4 檔 | PR API `changed_files=4`；`GET /pulls/38/files`；`git show --stat 97033905` | **相符**：`.github/workflows/ci-devsecops.yml`、`go.mod`、`README.md`、`README.en.md`（兩份 README 皆只改第 16 行釘版句）。blobs：yml `686510e3…`、go.mod `ddc87cb0…`、README.md `1327044a…`、README.en.md `e99491b8…`。PR 為 +31／−7、1 個 commit |
| PR diff 與本機 commit `97033905` 一致 | 未驗證 API 之 PR diff 與 `git show 97033905` 位元組比對 | **位元組相同**，sha256 皆 `477b3d5c7ff52e92837bb419b61d2838d72863af7997e89d345343f6f2c317e3`（4546 bytes） |
| 與已核 patch `c30369b2…` 一致 | 與維運已核 patch 比對 | **內容相符**。唯一差異為 git 格式的 trailing footer（`--` 與 `2.47.3`），不改檔案內容；go.mod／workflow blobs 與 proposed 檔相符 |
| 四項 required check 全綠 | run 46577913581 jobs API；Checks／jobs 結論 | **四 job 皆 success**（見 §2）。舊式 combined commit status API 為 pending／total 0，因本儲存庫以 Checks 為準、未使用 legacy statuses，**不構成** required check 失敗 |
| run 46577913581 綁此 head | run API `head_sha`、`event`、`conclusion` | **相符**（見 §0） |

分支保護／required checks（能查多少查多少，未驗證）：

- 公開 ruleset API：`main-required-checks`（id 24629805）與 `main-pr-review`（id 24629854）皆 active、作用於 `~DEFAULT_BRANCH`、無 bypass。required checks 仍為 `secrets-gitleaks`、`sast-gosec`、`sca-govulncheck`、`unit-test`，且 `strict_required_status_checks_policy: true`。**未查得**本 PR 放寬門檻或改弱 ruleset。
- 經典 branch-protection API 未驗證回 **401**，無法用該端點佐證；`get_branch`／同等可見資訊顯示經典 required_status_checks enforcement 為 off，實際控制在 ruleset。此為可見範圍限制，不解釋成「沒有保護」。

本輪**未**對 PR 留言、review、approve、merge 或 push，亦未 commit。

---

## 2. Run 46577913581 各 job

皆 `head_sha=9703390518f25e162a9d2a7d17bd62d5b0bea120`，conclusion＝success。時間已自 API 之 UTC 轉換為 Asia/Taipei。

| Job | id | 開始（Asia/Taipei） | 結束（Asia/Taipei） | conclusion |
|---|---|---|---|---|
| sca-govulncheck | 142404944957 | 2026-12-01 12:44:35 | 2026-12-01 12:45:20 | success |
| sast-gosec | 142404945206 | 2026-12-01 12:44:35 | 2026-12-01 12:46:14 | success |
| secrets-gitleaks | 142404945224 | 2026-12-01 12:44:35 | 2026-12-01 12:44:40 | success |
| unit-test | 142404945374 | 2026-12-01 12:44:34 | 2026-12-01 12:45:46 | success |

與 S2／§8.1 相關的步驟位置（皆 success）：

- 三個 Go job：步驟 3 為 `actions/setup-go@40f1582b…`，步驟 4 為「Assert Go toolchain is go1.27.4 (SCR-053)」。sast-gosec 斷言在 Install gosec 之前；sca-govulncheck 在 Ensure go.sum present 之前；unit-test 在 go vet 之前。符合 39 號 §8.1。
- secrets-gitleaks **沒有**該斷言步驟（符合 L8 要求）。
- unit-test 步驟 6「go test (-race, JSON)」success；步驟 7「ENG-011 per-source isolation test must PASS (no SKIP)」success；步驟 8 上傳 artifact。

Artifact（API 清單可讀，本體未下載，見 §3）：

- 名稱 `go-test-json`，id **15453352784**，size_in_bytes 16011，expired=false，expires_at 2026-12-15 12:45:43 Asia/Taipei，官方 digest `sha256:6bf9db2baf01d6a367b248276af4b8e1e7c2d33f45bc43afcaf8f2346be096ff`，所屬 run head_sha 同為 `97033905`。

---

## 3. CI log／artifact 取得途徑（哪些靠原文、哪些拿不到）

| 途徑 | 結果 |
|---|---|
| cursor-github MCP（先試）：`get_job_logs` | **取得**四個 job 的完整 Actions log。MCP 回傳帶有資料圍欄；本目錄 `logs/` 為去掉圍欄後的 log 原文，sha256 見 `SHA256SUMS` 與 `notes/00-log-provenance.txt` |
| 未驗證 API：job／run logs | **HTTP 403**（須 admin rights 等）。回應存於 `api/17-unauth-*`。與先前經驗一致 |
| cursor-github MCP：artifact 下載 | GetDynamicTools 以 pattern `artifact` 搜尋，**無對應工具** |
| 未驗證 API：`GET …/artifacts/15453352784/zip` | **HTTP 401** Requires authentication。回應存於 `api/15-artifact-15453352784-unauth-download.txt` |

因此：

- **已取得、可依 CI log 原文判定**：L1、L3、L4、L5、L6、L8；以及 L2 之記錄項；gosec v2.30.0 與指定 h1；govulncheck 安裝 `@v1.8.0`；unit-test 指令含 `-race`；ENG-011 之 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress`；dependency-review 無 Critical（僅作 L6 附帶記錄，不代替 L6）。
- **未取得、無法驗證（不得寫 PASS）**：L7 要求自 CI artifact `go-test-json` 核對之 **0 fail、0 skip、pass＝181**（含子測試；名稱集合指紋 `fbf1bb17…8b59`）以及 **TestCT_* 須 pass 14**。unit-test job 將 `go test -race -json ./...` 的 JSON `tee` 進 artifact，主套件輸出未以 `--- PASS:` 寫進 job log，故**不能**從 log 原文計得 181。此項標為 **待證**。補證須由**維運部**（或持有 Actions 讀取權限者）提供該 artifact 的 zip 複本（須可對照官方 digest `sha256:6bf9db2b…96ff`）或自該 zip 解出之 `go-test.json` 並附可驗證 sha256。

---

## 4. 依 CI log 原文抽出的實測

三個 Go job（sca-govulncheck、sast-gosec、unit-test）log 皆有：

- `Setup go version spec 1.27.4`
- `go version go1.27.4 linux/amd64`
- setup-go 環境輸出 `GOTOOLCHAIN='local'`、`GOVERSION='go1.27.4'`、`GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'`
- 斷言步驟 success，並印出 `go env GOVERSION=go1.27.4`
- 以 L1 指定之 QA-S5 字樣 `grep -E 'go1\.27\.3|go-1\.27\.3|spec 1\.27\.3|/go/1\.27\.3/'`：**0 命中**
- 以 L3 指定之 `grep -cE 'switching to go|downloading go1\.'`：**0**（完整 log）

secrets-gitleaks log 出現 `ci/CR-006-go-1.27.3` 字樣，來自 `git fetch` 遠端分支名，**不在** L1 三個 Go job 範圍，亦不屬於 QA-S5 要捕捉的工具鏈字樣。

**L2（只記錄，不作判定）**：三個 Go job 的 cache key 皆為

`setup-go-Linux-x64-ubuntu26-go-1.27.4-fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`

雜湊段與預期 `fa608eb4…685b`（`sha256(sha256(go.sum of 00fedc2d))`）**相符**。前綴為 `ubuntu26` 而非 CR 所寫 `ubuntu24`。依 L2 原文：「若 runner image 使 ubuntu24 段不同，記錄並轉品保」。unit-test 另有「Failed to save: Unable to reserve cache with key … another job may be creating this cache」，屬快取寫入競爭，L2 不作判定。

**L4**：sast-gosec「Verify gosec module hash (CR-002)」有

`mod	github.com/securego/gosec/v2	v2.30.0	h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`

以及 `gosec h1 OK`。安裝指令為 `go install github.com/securego/gosec/v2/cmd/gosec@v2.30.0`。

**L5**：命令列仍為 `"$(go env GOPATH)/bin/gosec" -fmt=text -no-fail=false -severity=high -tests ./...`。Summary：**Files 57／Lines 7485／Nosec 0／Issues 0**，與 merge-base 基準 run 41777183872 **逐項相同**；步驟 success（exit 0）。

**L6**：只看「Run govulncheck」步驟。指令 `govulncheck ./...`；輸出 **`No vulnerabilities found.` 恰 1 次**；`This scan also found` **0 次**；**未出現** GO-2026-6859；步驟 success（exit 0）。安裝為 `go install golang.org/x/vuln/cmd/govulncheck@v1.8.0`，並有 `go: downloading golang.org/x/vuln v1.8.0`。同 job 之 dependency-review 寫明未偵測到 severity critical 或以上、亦無 denied packages；依 CR，**不用**它代替 L6。相對於 L6「變更前」PR #37 run 44481880764（僅 GO-2026-6859、exit 3），變更後符合「無該項、No vulnerabilities found」。未見其他漏洞項目。

**L7（部分可見、計數待證）**：同 job L1 為 go1.27.4（已於 log 證實）。指令含 `-race`。步驟「go test (-race, JSON)」success。步驟 ENG-011 之 log 有 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress (0.26s)`。**pass＝181、0 fail、0 skip、TestCT_* 14、指紋 `fbf1bb17…8b59`：未取得 CI artifact，無法驗證。**

**L8**：見上。三個 Go job 皆有指定名稱之斷言步驟、位於 setup-go 之後、success、log 有 `go env GOVERSION=go1.27.4`；setup-go 環境輸出為 `GOTOOLCHAIN='local'`。gitleaks 無此步驟。L8 先前「待 PR 實測」在**本 run 的 log 原文**上已可判定。

---

## 5. 本機輔證（明確標示：不等於 CI 實測）

於獨立 worktree（commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`），使用官方 go1.27.4（`GOROOT=/workspace/sec-go1274/toolchains/go1.27.4/go`，tarball sha256 先前已核 `7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840`）與 `GOTOOLCHAIN=local`，時間約 2026-12-01 12:51:38–12:52:51 Asia/Taipei。原始輸出在 `local-aux/`。

| 項目 | 結果 | 說明 |
|---|---|---|
| `go env GOVERSION`／`GOTOOLCHAIN` | `go1.27.4`／`local` | 輔證 |
| gosec 二進位 | `mod github.com/securego/gosec/v2 v2.30.0 h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=` | 與 L4 指定 h1 相同 |
| gosec（對齊 CI 命令列 `-fmt=text -no-fail=false -severity=high -tests ./...`） | exit 0；Files 57／Lines 7485／Nosec 0／Issues 0 | 與 L5 基準及本 run CI log **數字相同**，仍**不得**代替 CI L5（L5 已有 CI log 原文） |
| govulncheck v1.8.0 | exit 0；`No vulnerabilities found.`；無 GO-2026-6859 | 輔證，不得代替 L6 |
| `go test -race -count=1 -json ./...` | exit 0；測試層級 **pass 181、fail 0、skip 0**；TestCT_* **14**（含子測試）；套件 `internal/ports` 無測試檔，json 出現 package-level skip（與 CR v0.4 §5 本機實測記載一致），**不計入** L7 的測試層級 skip | 輔證，**不得代替** CI artifact。以測試名稱（含 181 筆 pass、換行拼接）自算 sha256 `eb0875d69ac9dbada0692421ac376b5f2ff8f60d624a7b88becaee4b408f85f8`；**未**重現品保指紋 `fbf1bb17…8b59` 的計算方法，故不宣稱指紋相符 |

另：同一二進位若省略 `-tests` 會得到 Files 19／Lines 1719（方法不同，不是樹狀差異）。輔證以對齊 CI 的命令列為準。

---

## 6. 39 號 v0.4 §8 條件 S1～S9

| # | 判定 | 說明 |
|---|---|---|
| S1 | **PASS** | 單一非 merge commit、parent 為 base `00fedc2d`。四檔範圍與已核 patch 內容相符：go.mod 僅 `go 1.27.4`、無 toolchain 行；workflow 三處 `go-version: "1.27.4"`，`check-latest: false` 與 setup-go SHA 不變；三個 Go job 設 `GOTOOLCHAIN: local`；gosec pin／h1 未改；未夾帶門檻放寬、未改 job 名、commit 不含 ruleset。兩份 README 第 16 行釘版句符合 S1 允許的附帶文件（第 162 行） |
| S2 | **PASS**（本 head／本 run；書面即本檔） | 四項 required checks 皆 success。三個 Go job 的 log 為 go1.27.4；govulncheck 步驟 exit 0 且無切換工具鏈字樣（L3＝0）；斷言步驟存在且 success。本文件即對該 head 的書面確認。L7 計數不在 S2 文字範圍，另於 §8／§10 以待證處理 |
| S3 | **待證** | 時點為合併後 main push run。尚未發生 |
| S4 | **待證** | 合併後 7 日內之 G404 金絲雀。**推金絲雀分支前須經使用者核准**，不得以本檔或轉述取代。本 PR 不含金絲雀分支（查證時 `canary/cr007-g404-red` 非本任務推送範圍，本輪未推） |
| S5 | **部分完成／其餘待證** | README.md／README.en.md 釘版句已隨本體 commit（建議方案，已在 S1 接受）。03 號 §2 與 01-ci-pipeline §2.1 建議於 S3 之後改（等 S4 亦接受），尚未到時點 |
| S6 | **待證** | G5 部署清單改為正式建置 Go＝CI 1.27.4。時點為 G5 前 |
| S7 | **不適用** | 未回滾 |
| S8 | **待證**（非本 PR 合併條件之阻擋項，但是後續約束） | PR #37 等 CR-007 進 main 後再合；同步 main 用一般 merge、不 rebase（D-10）。本 PR 不請求合併 #37 |
| S9 | **部分完成／其餘待證** | S2 段：本 run log 已證實 `GOTOOLCHAIN='local'` 生效。S3 段待合併後 main push run。不得只憑註解結案 |

---

## 7. 39 號 v0.4 §10（第 1～11 項，對實際 PR head 再確認）

§10 原是對 CR 草稿的評估清單；因擬議 commit／patch 未變，13 號已確認對 CR-007 v0.4 仍成立。本輪對 **PR #38 head＝該擬議 commit** 再核一次：

| # | 判定 | 說明 |
|---|---|---|
| 1 | **PASS** | 仍為標準變更 CR-007；與本 PR 標題／範圍一致 |
| 2 | **PASS** | PR／commit 之 go.mod 與已核 proposed 相符：僅 `go 1.27.4`、無 toolchain 行 |
| 3 | **PASS** | 擬議 workflow 三處 1.27.4、`check-latest: false`、setup-go SHA、gosec 安裝與 h1 比對未改。已由 PR diff 與 log（實際安裝 v2.30.0／v1.8.0）再確認 |
| 4 | **PASS** | 三個 Go job 皆有 job 層級 `GOTOOLCHAIN: local`；gitleaks 未設。log 環境輸出為 `'local'` |
| 5 | **PASS**（設計已於先前確認；**本 run CI／L8 已實測**） | 斷言步驟位置與失敗條件符合 §8.1。CI log 顯示步驟 success 且 `go env GOVERSION=go1.27.4`。此項不再「待 CI 實測」 |
| 6 | **PASS** | 就本 commit／可見 ruleset 而言，未放寬門檻、未改 job 名、required checks 仍四項且 strict。經典 branch-protection API 401 不影響對 ruleset 的可見結論 |
| 7 | **PASS**（附說明，與先前相同） | 單一 parent 的非 merge commit，4 檔，README 僅第 16 行 |
| 8 | **PASS** | 回滾說明仍在 CR §7，本 PR 未改該政策文字（本 PR 不含 CR 正文） |
| 9 | **PASS**（計畫層；執行仍待 S4） | 金絲雀計畫含「推分支前須使用者核准」。本文件不構成該核准 |
| 10 | **PASS** | 文件影響清單既有結論仍成立；本輪未改寫歷史 evidence |
| 11 | **PASS** | 已核 patch／proposed 雜湊與本 PR 內容相符；本目錄另附本輪 API／log 之 SHA256SUMS |

---

## 8. CR-007 v0.4 L1～L8 判定（綁 run 46577913581）

L 判準對「PR 最新 head 的 run」與「合併後 main push run」都要成立。下表僅判定**本 PR head 之本 run**。合併後須另取 main push run 再判，不得沿用本表當作 S3。

| # | 判定 | 依據 |
|---|---|---|
| L1 | **PASS** | 三個 Go job 的 CI log 原文：spec 1.27.4、`go version go1.27.4 linux/amd64`、`GOVERSION='go1.27.4'`、指定 GOROOT、`GOTOOLCHAIN='local'`；QA-S5 字樣 0 命中 |
| L2 | **記錄（不作判定）** | 雜湊段 `fa608eb4…685b` 相符；前綴為 `ubuntu26` 而非 `ubuntu24`。**轉品保**（見發現項 F1） |
| L3 | **PASS** | 三個 Go job 完整 log 之指定 grep 計數為 0 |
| L4 | **PASS** | 指定 mod 行與 `gosec h1 OK` 皆在 CI log |
| L5 | **PASS** | 命令列未改；Issues 0、Nosec 0、exit 0；Files／Lines＝57／7485，與基準相同 |
| L6 | **PASS** | 「Run govulncheck」：`No vulnerabilities found.`＝1、`This scan also found`＝0、exit 0、無 GO-2026-6859、無其他漏洞項目 |
| L7 | **待證（未取得、無法驗證）** | CI artifact 未取得（401／無 MCP 工具）。log 可證：同 job L1 為 go1.27.4、指令含 `-race`、測試步驟 success、ENG-011 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress` 存在。**不得**以本機 181／TestCT 14 寫成 L7 PASS |
| L8 | **PASS** | 三個 Go job 皆有指定名稱斷言步驟、在 setup-go 之後、success、`go env GOVERSION=go1.27.4`；setup-go 輸出 `GOTOOLCHAIN='local'`；gitleaks 無此步驟 |

39 號 §9 合併前驗收（對本 head／本 run）：

1. 四項 required checks 皆 success：**PASS**
2. govulncheck exit 0、輸出無 GO-2026-6859：**PASS**
3. 三個 Go job 工具鏈為 go1.27.4：**PASS**
4. 正式／可執行產出若有建置，`go version -m` 為 go1.27.4：**不適用**（本 run 無正式／可執行產出之建置步驟）
5. S1 範圍檢查：**PASS**
6. 安全部出具綁定該 head 的書面確認：**本文件（有條件，見 §10）**

合併後 §9 第 7～8 項、PR #37 第 9～10 項：待後續時點。

---

## 9. 發現項（嚴重度標註）

| ID | 嚴重度 | 內容 |
|---|---|---|
| F1 | **記錄／資訊**（不構成 L 判定失敗） | L2 cache key 前綴為 `ubuntu26`，與 CR 所載 `ubuntu24` 不同；雜湊段未變。依 L2 轉品保記錄 runner image 差異 |
| F2 | **待證**（影響本文件只能出有條件結論） | 未能取得 run 46577913581 之 artifact `go-test-json`（id 15453352784，官方 digest `sha256:6bf9db2baf01d6a367b248276af4b8e1e7c2d33f45bc43afcaf8f2346be096ff`），故 L7 之 pass＝181、0 fail、0 skip、TestCT_* 14、指紋 `fbf1bb17…8b59` **無法驗證**。請維運部提供可對照該 digest 的 zip 複本或解出之 `go-test.json`（須附可驗證 sha256） |
| F3 | **記錄／資訊** | 未驗證 API 無法下載 job log（403）與 artifact（401）。本輪改以已授權之 cursor-github MCP `get_job_logs` 取得 log 原文；artifact 仍無讀取途徑 |
| F4 | **記錄／資訊** | `pull_request` 事件检出 `refs/pull/38/merge`（`01855fb2…`）。已核 head 與 merge 的 tree 相同（`3f7ac34d…`），不視為測到不同程式 |
| F5 | **無** | 本 PR 的 diff／CI log **未發現**須阻擋合併的安全缺陷（無新增 HIGH／CRITICAL gosec issue、無 govulncheck 發現項、無門檻放寬、無 ruleset 改弱）。**無必改項**。此句不取消 F2 造成的有條件結論 |

未寫 exploit，未重現漏洞利用步驟。

---

## 10. 結論（有條件；僅是安全部意見）

在本文件綁定的 head `9703390518f25e162a9d2a7d17bd62d5b0bea120`、base `00fedc2d131b58e23961df6f410776fc39dd280f`、以及 run **46577913581**（該 run 的 `head_sha` 同為上述 head）範圍內：

- S1、S2（本 run）與 §10 第 1～11 項對此實際 PR head **成立**。
- L1、L3、L4、L5、L6、L8：**PASS**（依 CI log 原文）。L2：記錄 ubuntu26／雜湊段相符，轉品保。
- L7：**待證**（CI artifact 未取得，不得寫 PASS）。本機輔證見 §5，不得代替。

因此，安全部對合併的意見是：

**有條件支持**將 PR #38 此 head 視為已滿足除 L7 計數外的合併前安全條件；**條件**為：對 artifact 15453352784（官方 digest `sha256:6bf9db2baf01d6a367b248276af4b8e1e7c2d33f45bc43afcaf8f2346be096ff`）核對結果為測試層級 0 fail、0 skip、pass＝181，且 TestCT_* pass 14（若名稱集合指紋可依品保方法重算，應再對照 `fbf1bb17…8b59`）。在該補證完成並經安全部（或使用者指定之覆核）記入之前，**不得把本文件讀成無條件同意合併**。

補充（即使 L7 補證完成後仍適用）：

- 本意見**僅是安全部意見**。合併由**使用者本人**決定。Grok Bot 轉述不得取代該決定。
- 本文件不是 GitHub approve，安全部不會在 PR 上留言或按合併。
- **G404 金絲雀推送仍須使用者另行核准**，不得以本檔或轉述取代（S4）。
- 合併後仍須取得 main push run 的 L1～L8（含屆時仍有效的 L7 artifact），S3／S9 後半才可結案。
- PR #37 仍須等 CR-007 進 main 後，以一般 merge（不 rebase）同步並重取四綠（S8、D-10）。

---

## 11. 失效條款

本結論在下列任一情形**立即失效**，須對當時 head／run 重做書面：

1. PR #38 的 head 不再是 `9703390518f25e162a9d2a7d17bd62d5b0bea120`。
2. base／`refs/heads/main` 不再是 `00fedc2d131b58e23961df6f410776fc39dd280f`（含 main 前進後須依審查部 S3 重取 L5／L7 基準並重跑）。
3. 對同一 head 重跑 CI，新 run 的 conclusion、任一 required job 結論、或 L1～L8（含日後補得之 L7 計數）與本 run 46577913581 所載不同。
4. 補提供之 artifact 無法對照官方 digest `sha256:6bf9db2b…96ff`，或其內容顯示 fail／skip／pass／TestCT_* 與 L7 不符。
5. 本證據目錄內已列入 SHA256SUMS 的檔案被改寫，或 PR diff 與已核 patch 內容不再相符。
6. 四項 required checks 或 ruleset 被改弱。

本文件不因「後來另有口頭／轉述同意」而自動升級為無條件合併意見。

---

## 12. 需要誰提供的補證

| 項目 | 提供方 | 內容 | 驗收 |
|---|---|---|---|
| L7 CI 計數 | 維運部（或具 Actions 讀取權限、能下載該 artifact 者） | run 46577913581、artifact id 15453352784、名稱 `go-test-json` 之 zip 複本，或解出的 `go-test.json` | zip 須可對照官方 digest `sha256:6bf9db2baf01d6a367b248276af4b8e1e7c2d33f45bc43afcaf8f2346be096ff`；檔案另附可驗證 sha256。解析後須為 0 fail、0 skip、pass＝181、TestCT_* 14 |

品保可依其方法核對名稱集合指紋。安全部在收到可驗證複本後可另出補記或新號書面；在此之前 L7 維持待證。

---

## 13. 本目錄證據索引

log 原文、API 回覆、diff、本機輔證與本檔之 sha256 見同目錄 `SHA256SUMS`。關鍵 log：

- `logs/job-142404944957-sca-govulncheck.log`
- `logs/job-142404945206-sast-gosec.log`
- `logs/job-142404945224-secrets-gitleaks.log`
- `logs/job-142404945374-unit-test.log`

取得方式與圍欄處理見 `notes/00-log-provenance.txt`。

---

## 14. 既有證據目錄

本輪**只新增**本目錄 `docs/06-security/evidence/pr38-97033905/`，未改寫既有證據目錄或其 SHA256SUMS。出具時另行以 `sha256sum` 與 `sha256sum -c` 核對：

- `evidence/cr-007-review/SHA256SUMS` 預期 `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5`
- `evidence/cr-007-review-v0.2/SHA256SUMS` 預期 `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b`
- `evidence/cr-007-review-v0.2/SHA256SUMS.addendum` 預期 `3c1d6f8c6134fce47585578882e0bd53db420ee9ea66c3b1fd8805e9db0a0ac5`
- `evidence/cr-007-review-v0.4/SHA256SUMS` 預期 `beaab0db9777e14bb6dec2605b59614164c906377ce4bc3309acea394665a896`
- `evidence/go-2026-6859/SHA256SUMS` 預期 `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f`

核對記錄寫在出具後的驗證步驟（須 `-c` OK 且雜湊不變）。
