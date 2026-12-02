# SHORTURL PR #37 複審 #01 紀錄（審查部）

- 文件：PR #37 複審 #01（對初審 2026-11-04 退回之 PR37-R1、PR37-R2）
- 日期：2026-12-01
- 時區：Asia/Taipei（UTC+8）；帶 Z 或顯式偏移的來源時間已換算
- 負責角色：審查部
- 作者：審查部
- 專案：SHORTURL（https://github.com/444112029012/short-url/pull/37）
- 性質：只審不改專案檔；只出本機書面，不在 GitHub 留言、不推送、不聯絡其他部門 agent
- 初審紀錄：`/workspace/review-PR37-2026-11-04.md`，sha256 `a997d6d1c24b068e7d46b2188665a123ee94cd6a4e9168ef44ad071e4e031c00`（本輪重算相符）
- 結論：**通過**（可合併留言稿已備、未送出）

## 0. 綁定（本結論僅對下列值有效）

| 項目 | 值 |
|---|---|
| PR | #37，OPEN、非 draft；標題「test: 新增 UT-HR-405-ALLOW 驗證 405 Allow 標頭 (ENG-020)」；`mergeable=MERGEABLE`、`mergeStateStatus=BLOCKED`、`reviewDecision=REVIEW_REQUIRED` |
| head | `158d22f17be9b9ff813c70ebd96800bbd617c343`（分支 `test/ENG-020-405-allow-header`） |
| 合併性質 | 一般 merge commit（兩個 parent，非 rebase、timeline 無 `head_ref_force_pushed`） |
| parents（依序） | `80bac18a9ce721cc6303194bbbd0e7a3b90adebe`（原 #37 測試補強）、`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（現行 main／CR-007 merge） |
| base／main | `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（`baseRefOid`、`git ls-remote refs/heads/main`、第二 parent 一致） |
| run | **46590572090**（event=`pull_request`，`head_sha` 同上述 head，attempt 1；建立 2026-12-01 14:27:26、完成 14:29:14 Asia/Taipei；該 head 僅此 ci-devsecops run） |
| 相對 main 的變更 | 只新增 1 檔 `internal/httpapi/method_not_allowed_test.go`（+69/−0）；測試檔 blob `914b66e335a825947f78ea7b4e86aa23ae162754`，與 `80bac18a` 位元組相同。`git diff 80bac18a 158d22f1` 即為合入 CR-007 的 4 檔，無額外夾帶 |

head、base、run 任一變動，本結論立即失效，須重審。

## 1. 結論

**通過。** PR37-R1、PR37-R2 **關閉**。無新必改項。本結論只表示此 head／此 run 已滿足合併前審查條件，可合併留言稿可備；**不是**已在 GitHub 留言或 approve，也不是合併本身。合併仍須使用者本人核准。若合併走 admin bypass，比照 RR-011／PR #38 建議，不構成本次退回理由。

DEF-PR36-01：關閉條件在本 head 已滿足（測試能抓到 Allow 重複與缺漏）；**正式關閉時點**依品保書面，為 PR #37 合併進 main 且該次 main push run 的 `TestUTHR405Allow` 為 pass（列為 S5，不阻擋）。

### 必改清單（R）

無。

### 退回項關閉狀態

- **PR37-R1：關閉。** 品保已出具綁定現行 head `158d22f17be9b9ff813c70ebd96800bbd617c343` 與 run 46590572090 的書面結論（見 §2.3）。初審要求綁定當時 head `2921d698`／run 41778781018；其後依 D-10 以一般 merge 同步新 main，head 已變，書面綁定**現行** head／run 是正確作法。結論：R1 通過、無缺陷；QA-CR007-17 通過；DEF-PR36-01 關閉條件已滿足、待合併後確認。
- **PR37-R2：關閉（採 (a)）。** 測試已補 `QUERY /health`（期望 Allow=GET）、405 主體為空、沒有 Content-Type；並有 v5.3.0 RED／v5.4.0 GREEN 證據。審查部已讀測試檔、自 CI artifact 確認 7 個子測試皆 pass，並在本機暫存 checkout（非專案檔）用 Go 1.27.4、`GOTOOLCHAIN=local` 重現：v5.4.0 全 PASS；降到 v5.3.0 後 FAIL（`POST /health`、`PUT /health` 得 `["GET" "GET"]` 重複，`QUERY /health` 得 `[]` 缺漏，其餘 4 案 pass），與品保 `red-green-chi-v530-v540.txt` 相符。初審 S1（`len(Values("Allow"))==1`）亦已寫進同一迴圈，一併關閉。

### 非阻擋項（S）

- **PR37-S1：關閉**（見上，已補單行 Allow 斷言）。
- **PR37-S2｜入庫｜UT 與品保／安全證據目前仍在本機目錄｜建議與既有文件入庫一併處理｜研發部／品保部／安全部**（初審留下，仍不阻擋）
- **PR37-S3｜決策紀錄｜2026-11-04 t429u 單次授權 Grok 代為決定推送 2921d698，當時建議登記 decision-log｜補記即可｜總協調**（初審留下，與本 head 推送無關；本 head 的推送已有使用者在研發部聊天的親口核准，見 §5）
- **PR37-S4｜追蹤表｜DEF-PR36-01／C1 與 Dependabot #1 狀態待写入 return-items-tracker｜合併後一併更新｜總協調**（初審留下，仍不阻擋）
- **PR37-S5｜DEF-PR36-01 正式關閉時點｜關閉條件已滿足，正式關閉須等合併後 main push run 的 `TestUTHR405Allow` 為 pass｜合併後由品保取證記錄｜品保部**
- **PR37-S6｜L5 基準｜本 run gosec 為 Files 58／Lines 7554（相對 main 57／7485），差異已由新測試檔 +1／+69 完全解釋，Issues 0、Nosec 0；安全部 19 號判 L5 PASS，建議合併後以 main push run 重取基準｜合併後更新紀錄基準，勿把檔數／行數寫死｜安全部／品保部**

---

## 2. 自行核實

Grok 宣稱只作對照；下列均由審查部本輪重查或重算。

### 2.1 遠端、merge、範圍、四綠

- `git ls-remote`：`refs/heads/main`＝`90e55d61aea20d0a6eb021872ae8557a6c6b84ae`；`refs/pull/37/head`＝`158d22f17be9b9ff813c70ebd96800bbd617c343`。
- `gh pr view`／commit API：head 同上；parents 依序 `80bac18a…`、`90e55d61…`；message `Merge branch 'main' into test/ENG-020-405-allow-header`。相對 main ahead 3（含兩個測試 commit 與本 merge）、behind 0、只改上述 1 檔。
- run 46590572090：conclusion success。四項 required check 皆 success，`head_sha` 皆為 `158d22f1…`：secrets-gitleaks 142447118784、sca-govulncheck 142447118626、unit-test 142447118614、sast-gosec 142447118165。

### 2.2 測試檔與 R2 逐條、CI artifact、本機重跑

測試檔（GitHub 與安全部 `src/` 複本 sha256 皆為 `4c23a50fec2d2ca87d304a015fcf169087a560135e8a098e74ba799b4a1ddec2`，blob `914b66e3…`）：

- 第 25 行：`{"health QUERY (chi v5.4.0 known method)", "QUERY", "/health", []string{http.MethodGet}}`
- 第 42–44 行：對每個案例（含 QUERY）斷言 `rec.Body.Len() != 0` 則失敗（主體為空）
- 第 45–47 行：以 `rec.Header()["Content-Type"]` 判斷鍵不存在（無 Content-Type）
- 第 39–41 行：`len(rec.Header().Values("Allow")) != 1` 則失敗（關閉 S1）

CI artifact 15458303885（name `go-test-json`）：官方 digest `sha256:e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43`；`expired=false`；到期 2026-12-15T06:28:44Z＝**2026-12-15 14:28:44 Asia/Taipei**。本機 `/workspace/rebuild/pr37-158d22f1-artifact/artifact.zip` sha256 **相同**。解出之 `go-test.json` sha256 `194beac10edd93ad4f890fadee528827576b869d6e7ca3665a8bbeeb241f86b3`。審查部自算測試層級：**189 pass／0 fail／0 skip**（另有套件層級 skip `internal/ports`，不計為測試 skip）。名稱集合指紋 `adbb2e22bbbcd5f3b27103e7e0ee68e99f43122c16477eb920272b9d66fd62ae`，與舊 `80bac18a` names 檔位元組相同；相對 main 基準 181 新增 8 筆，皆為 `TestUTHR405Allow` 及其 7 個子測試，均為 pass。

本機重跑（`/tmp/pr37-review-src` 暫存 checkout，**未改** `/workspace/projects/short-url` 或遠端）：Go 1.27.4、`GOTOOLCHAIN=local`，`go test ./internal/httpapi/ -run TestUTHR405Allow` 在 v5.4.0 為 PASS（7/7）；同一樹降 chi 至 v5.3.0 後 FAIL，失敗內容與品保 `red-green-chi-v530-v540.txt`（sha256 `211bc7302141d3f9658d27bc0a24743756fd8355e38953a7d49db7e7de1371f4`）一致。

### 2.3 品保書面

路徑：`/workspace/rebuild/cr-007-qa/QA-PR37-R1-head-158d22f1-run46590572090-2026-12-01.md`

- 審查部自算 sha256 **`59580ce6eb3d0a6c0c926a0b8ca0997929871761649b62740f8b5fbc04569387`**（git blob `4194ba472d01a60cd8d482f41a3d56f8af2a4703`）。與宣稱相符。
- 作者／負責角色：品保部；狀態「品保出具」。綁定本 head、本 run、base `90e55d61…`。
- 結論：R1 通過、不阻擋合併、沒有缺陷。DEF-PR36-01 關閉條件已滿足，正式關閉待合併後。L5 58／7554 已解釋並轉安全部。
- 品保部聊天（`in=c32c407f-6c5a-4651-9ec8-4286f95d70b0`）position 166／167 為該部門回報同一書面與同一雜湊，與檔案本身一致，作為「本人部門出具」之對照，不以轉述代替檔案核對。

### 2.4 安全部 19 號、20 號

目錄：`/workspace/projects/short-url/docs/06-security/evidence/pr37-158d22f1/`（本機證據，尚未入庫遠端）

| 檔 | 審查部自算 sha256 |
|---|---|
| 19 號 | `a67125ede0d000d8d0cf2b5355d2bd7e92ab69076ea583f6a496880e80653fac`（blob `c4674051060030cd779a473001a5dc8069fd96b2`） |
| 20 號（L7 增補） | `72e753215fd704170bb6ea40628d641087c6ad95eea5c945fb8f7fbd7799c391`（blob `145a9fc89ffb56e9b40d517d397a158705ccf0da`） |
| SHA256SUMS | `22bda2f7fea20bb1583f95ae4724a6bdc9db45a1ccbacd9e11437074147d7d58`；本輪 `-c` OK |
| SHA256SUMS.addendum | `f8ed389b8b46784ae1547e6b4cefa49200066918823c828da10df0d0c3e96cc1`；本輪 `-c` OK |

- 19 號：安全部出具，時間 2026-12-01 14:37:01 Asia/Taipei。綁本 head／base／run。S8 同步與重取四綠 PASS；L5 PASS（差異已解釋）；當時 L7 待證，結論為有條件支持合併。
- 20 號：對同一官方 digest 獨立驗證後 **L7 PASS**，將合併前意見更新為 **「無條件支持合併」**。19 號正文不改寫，衝突以 20 號就 L7 與合併條件為準。
- 安全部聊天（`in=db730774-2688-48b2-b403-bc1fba1f5f4e`）position 423／428 回報的雜湊與上表相符。

審查部自算之 189／0／0 與 zip digest 與 20 號、品保一致。

---

## 3. 四層檢查

- ① **完整性：** 品保 R1 書面已到（綁現行 head／run）。安全部 19／20 號已到。四項 required checks 全綠。通過。
- ② **一致性：** 測試與 README 第 68 行（405 主體為空、沒有 Content-Type、Allow 列出允許方法）、品保 §2.4、DEF-PR36-01 預期（重複與缺漏都要能測出）已對上。相對 main 只新增測試檔，與「main＋#37 原改動」無夾帶。通過。
- ③ **可追溯性：** SEC-010、ENG-020、UT-HR-405-ALLOW、DEF-PR36-01、QA-CR007-17／S8（D-10 一般 merge）可串起來。矩陣／tracker 更新仍為 S4，不阻擋。通過。
- ④ **目標達成：** UT-HR-405-ALLOW 在 CI 與本機皆綠；v5.3.0 能測出 Allow 重複與 QUERY 缺漏。C1（關閉 DEF-PR36-01）的測試條件已滿足，正式關閉時點依品保為合併後（S5）。通過。

---

## 4. 推送核准核實（ReadTranscript，write_to_file）

來源：研發部 `in=075650ac-e79d-48b4-be81-0a38cc650656`。

- 逐字稿 **position 315**
- speaker：**汐 潮**，speakerId：**`cu:401990337`**
- 原話（一字不改）：「核准把 158d22f17be9b9ff813c70ebd96800bbd617c343 推送到分支 test/ENG-020-405-allow-header（PR #37）。」
- 完整 SHA 即本結論所綁 head，對象為 PR #37 該分支。前一則研發部說明 merge 尚未推送，並請使用者回覆；下一則研發部「收到」後以一般推送（快轉 80bac18a→158d22f1）。
- 該則 JSON **未附獨立時間戳**。研發部後續回報為 2026-12-01 **14:27**（Asia/Taipei）。PR `updatedAt` 14:27:22、run 建立 14:27:26，與該時序相符。本機 merge 的 author 時間為 13:27:22（先合後等核准再推），不與其衝突。

---

## 5. 產出

| 檔 | 說明 |
|---|---|
| `/workspace/review-PR37-2026-12-01-recheck-01.md` | 本紀錄（sha256 寫入後另算，與 git blob 分開） |
| `/workspace/pr37-comment.md` | 「可合併」留言稿，綁 head／base／run；**未送出** |

本紀錄結束。
