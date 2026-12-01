# 16 號：安全部對 PR #38 L7（CI artifact `go-test-json`）之增補與結案

- **編號**：16 號（安全部增補書面；結案 14 號之 L7 待證條件）
- **性質**：對 14 號的增補。**不取代、不修改** 14 號正文或其 `SHA256SUMS`。15 號（O1）仍有效、其檔案雜湊不變。本號只補 L7 的 CI artifact 核對，並依結果更新合併前安全意見。
- **出具**：安全部
- **出具時間**：2026-12-01 13:03:21 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 13:00 Grok Bot 轉述，記為 **relayed**。轉述不得取代使用者本人決定；下列數字與雜湊均為安全部自算，非照抄。
- **綁定**：PR #38，head `9703390518f25e162a9d2a7d17bd62d5b0bea120`，base／main `00fedc2d131b58e23961df6f410776fc39dd280f`，run **46577913581**（該 run 的 `head_sha` 同為上述 head），artifact **15453352784**（名稱 `go-test-json`）。
- **對照書面**：
  - 14 號 sha256 `54f6f603e3ba8b2d06b698b2a175861f877458c8a509b2ea5ccb88900b45c203`
  - 14 號目錄原 `SHA256SUMS` sha256 `f8bbd02dcb59a0a327622cd17e25cf10814b66b663c150267e15abb40694a589`（本號出具時復核，未改寫）
  - 15 號 sha256 `b8b475e4037fcae83185276b03a6c03be5582a499444715cdec4b5fe0ec06722`（未改寫）
- **本檔與新增證據雜湊**：寫入後列入同目錄 `SHA256SUMS.addendum`（更新並重算該 addendum 檔雜湊；不寫入原 `SHA256SUMS`）。

本輪只放本機，未 commit，未在 PR 留言／review／approve／merge／push。

---

## 1. 來源與獨立驗證

Grok Bot 宣稱以使用者已登入的 `gh` 將 artifact 15453352784 下載至 `/workspace/rebuild/pr38-artifact/`。該目錄屬其他工作樹，安全部**只讀**，未改其內容。安全部不採信轉述數字，以下皆自行重算。

### 1.1 Artifact 與 run 之綁定（未驗證 API，本輪重取）

`GET /repos/444112029012/short-url/actions/runs/46577913581/artifacts` 與 `GET /repos/…/actions/artifacts/15453352784`（HTTP 200，2026-12-01 13:01:26 Asia/Taipei）顯示：

| 欄 | 值 |
|---|---|
| id | 15453352784 |
| name | `go-test-json` |
| size_in_bytes | 16011 |
| expired | false |
| digest | `sha256:6bf9db2baf01d6a367b248276af4b8e1e7c2d33f45bc43afcaf8f2346be096ff` |
| created_at | 2026-12-01T04:45:43Z（2026-12-01 12:45:43 Asia/Taipei） |
| expires_at | 2026-12-15T04:45:43Z（2026-12-15 12:45:43 Asia/Taipei） |
| workflow_run.id | **46577913581** |
| workflow_run.head_sha | **9703390518f25e162a9d2a7d17bd62d5b0bea120** |
| workflow_run.head_branch | `ci/CR-007-go-1.27.4` |

此 digest 與 14 號當時自同一（當時已取得的）artifacts API 記下的官方 digest **逐字相同**。API 回覆複本存於 `l7-artifact/api-artifact-15453352784.json`。cursor-github MCP 仍無 artifact 下載工具；本號不依賴 MCP 下載。

### 1.2 Zip 與 `go-test.json` 自算雜湊

對 `/workspace/rebuild/pr38-artifact/artifact.zip` 自算：

`sha256 6bf9db2baf01d6a367b248276af4b8e1e7c2d33f45bc43afcaf8f2346be096ff`（16011 bytes）

與 14 號／本輪 API 官方 digest **相符**。該 zip 僅含一個檔案 `go-test.json`（zip 目錄記載長度 221786、時間 2026-12-01 04:45 UTC）。安全部自行解壓至 `/workspace/tmp/pr38-l7-artifact/`，再對解出檔與目錄中預置的 `go-test.json` 做 `cmp`，**位元組相同**。自算：

`go-test.json` sha256 `d981030ea2c06fa05b1ab88eea1d555fc99ca7c7354a1ac1236e5e8a35f951a3`（221786 bytes）

與該目錄 `SHA256SUMS` 所列兩列（zip `6bf9db2b…`、json `d981030e…`）**相符**（先自算、後對照，非先抄後填）。證據複本：`l7-artifact/15453352784-go-test-json.zip`、`l7-artifact/go-test.json`。

---

## 2. 自行解析 `go-test.json`

口徑（對齊 CR-007 v0.4 §5.1 L7）：**Test 層級**＝JSON 事件同時具有 `Test` 欄與 `Action` ∈ {pass, fail, skip}（**含子測試**，即名稱帶 `/` 者一併計入）。頂層＝`Test` 名稱不含 `/`。套件層（無 `Test` 欄）不計入 L7 的 pass／fail／skip。`TestCT_*` 計所有 `Test` 以 `TestCT_` 開頭的事件（含子測試）。

本 artifact（910 列，皆可解析）自算結果：

| 口徑 | pass | fail | skip |
|---|---:|---:|---:|
| **Test 層級（含子測試）＝L7 口徑** | **181** | **0** | **0** |
| 其中頂層（名稱不含 `/`） | 106 | 0 | 0 |
| 其中子測試（名稱含 `/`） | 75 | 0 | 0 |
| 套件層（不計入 L7） | 10 | 0 | 1（`internal/ports`，無測試檔、Elapsed 0；與 CR v0.4 §5 本機實測記載及 14 號輔證相同） |

- **TestCT_***：pass **14**、fail 0、skip 0（含子測試）。其中頂層 6、子測試 8（皆屬 `TestCT_ERR_01_AllErrorsUseEnumAndNoExtraFields/…`）。符合轉述所稱「含子測試，頂層 6」，且符合 L7「TestCT_* 須 pass 14」。
- **TestENG011_PerSourceIsolationByPeerAddress**：JSON 中為 pass（Elapsed 0.03s）。加上 14 號已自 unit-test log 取得之 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress (0.26s)`，L7 此條成立。（JSON 與 log 的耗時不同，屬不同步驟／輸出通道，不影響通過判定。）
- **`-race`**：`go-test.json` 事件**沒有** Go 版本欄位，輸出中也**沒有** `-race` 字樣（`go test -json` 預設不記錄旗標）。14 號已自 CI log 原文證實 unit-test 指令為 `go test -race -json ./...`。JSON 全部 `Output` 中 `DATA RACE`／`WARNING: DATA RACE` 計數為 **0**。
- **Go 版本**：本 JSON 無法讀出 `GOVERSION`。同 job 之 L1／L8 已由 14 號依 CI log 判定為 go1.27.4，本號不重複取證、亦不把 JSON 缺欄寫成 L1 失敗。
- 事件時間自 `2026-12-01T04:45:37Z` 起，落在 unit-test job（12:44:34–12:45:46 Asia/Taipei）與 artifact 建立時間之內，未見與其他 run 錯配的跡象。

### 2.1 與 14 號本機重跑、名稱集合指紋

14 號本機輔證（go1.27.4＋`GOTOOLCHAIN=local`，`go test -race -count=1 -json ./...`）為 Test 層級 181／0／0、TestCT_* 14。本 artifact 與該本機 `local-aux/go-test.json` 的 **181 組 (Package, Test) pass 集合完全相同**（差集為空）。

名稱集合指紋依品保／CR 方法：以 `Package`＋空白＋`Test` 組成列，`sort` 後接換行，再 sha256，得

`fbf1bb17009407486524e1af85ea13dbe32194a810f76c133d04ddb377718b59`

與 CR-007 v0.4 L7 所載基準指紋 `fbf1bb17…8b59` **相符**。本機輔證用同一算法亦得此值（14 號當時只用測試名稱、未加 Package 與結尾換行，故寫過 `eb0875d6…`；那是算法不同，不是集合不同）。本號以 `fbf1bb17…8b59` 為 L7 指紋判定。

### 2.2 與 CR v0.4 L7 條文逐項對照

L7 要求（本 PR head 之本 run）：同 job L1 為 go1.27.4（14 號已 PASS）；artifact `go-test-json` 為 **0 fail、0 skip、pass＝181**（含子測試；指紋 `fbf1bb17…8b59`）；TestCT_* pass **14**、0 fail；log 有 ENG-011 之 `--- PASS: …`；指令含 `-race`。

上列均已由 **CI artifact 原文＋既有 CI log** 滿足。套件層 `internal/ports` skip 不計入 L7 skip。

---

## 3. L7 判定與對 14 號條件的效果

**L7：PASS**（綁定 head `9703390518f25e162a9d2a7d17bd62d5b0bea120`、run 46577913581、artifact 15453352784、zip digest `sha256:6bf9db2baf01d6a367b248276af4b8e1e7c2d33f45bc43afcaf8f2346be096ff`）。

14 號 §10 所附條件為：對該 artifact（同一官方 digest）核對測試層級 0 fail、0 skip、pass＝181，且 TestCT_* pass 14。**該條件已滿足。** 14 號其餘已 PASS 項（L1、L3、L4、L5、L6、L8、S1、S2 之本 run 部分、§10 第 1～11 項、§9 合併前第 1～5 項）不因本號而撤回。15 號對 O1 的判斷不變。

因此，安全部對此 head／此 run 的合併前意見，由 14 號的「有條件支持」更新為：

**無條件支持合併。**

說明（即使改為無條件支持，下列仍適用，且不構成新的合併前阻擋項）：

- 此為**安全部意見**，不是 GitHub approve，也不是合併操作。**合併由使用者本人決定**；Grok Bot 轉述不得取代該決定。
- **G404 金絲雀推送仍須使用者另行核准**，不得以 14／15／16 號或轉述取代（S4）。
- **S3、S4、S6、S8 為合併後（或後續）約束，不阻擋本次合併前安全結論。** 合併後仍須另取 main push run 的 L1～L8（含當時有效之 L7 artifact）；S9 後半、PR #37 以一般 merge 同步等，依 14 號待辦。
- L2（ubuntu26 前綴）仍只記錄、轉品保，不作判定（15 號）。

---

## 4. head／base 複核與失效條款

`git ls-remote`（2026-12-01 13:01:26 Asia/Taipei）：

- `refs/heads/main`＝`00fedc2d131b58e23961df6f410776fc39dd280f`
- `refs/pull/38/head` 與 `refs/heads/ci/CR-007-go-1.27.4`＝`9703390518f25e162a9d2a7d17bd62d5b0bea120`
- `refs/pull/38/merge`＝`01855fb2d5190a15b0a7f504e958bc6a383a76e0`（與 14 號相同）

**未變。**

本號與 14 號相同，在下列任一情形立即失效，須對當時 head／run 重做書面：

1. PR #38 head 不再是 `9703390518f25e162a9d2a7d17bd62d5b0bea120`。
2. base／`refs/heads/main` 不再是 `00fedc2d131b58e23961df6f410776fc39dd280f`。
3. 對同一 head 重跑 CI，新 run 的 conclusion、任一 required job，或 L1～L8（含 L7 計數或 zip digest）與 run 46577913581／artifact 15453352784 所載不同。
4. 本證據目錄中已列入 `SHA256SUMS` 或 `SHA256SUMS.addendum` 的既有檔被改寫，或 PR diff 與已核 patch 內容不再相符。
5. 四項 required checks 或 ruleset 被改弱。

14 號正文不改寫；其「有條件」句由本號取代。若本號與 14 號衝突，以本號就 L7 與合併前結論之更新為準，其餘仍以 14／15 號為準。
