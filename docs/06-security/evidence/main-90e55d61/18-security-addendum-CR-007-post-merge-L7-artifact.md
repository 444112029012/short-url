# 18 號：安全部對 CR-007 合併後 L7（main push run artifact `go-test-json`）之增補與結案

- **編號**：18 號（安全部增補書面；結案 17 號之 L7 待證）
- **性質**：對 17 號的增補。**不取代、不修改** 17 號正文或其 `SHA256SUMS`。本號只補 main push run 46582647201 的 L7 CI artifact 核對，並依結果更新合併後「L1～L8 是否全部完成」的表述。
- **出具**：安全部
- **出具時間**：2026-12-01 13:33:14 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 13:32 Grok Bot 轉述，記為 **relayed**。轉述不得取代使用者本人決定；下列數字與雜湊均為安全部自算，非照抄。
- **綁定**：merge／main `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`，run **46582647201**（event=`push`、`head_branch=main`、該 run 的 `head_sha` 同為上述 sha），artifact **15454414374**（名稱 `go-test-json`）。
- **對照書面**：
  - 17 號 sha256 `7e52c0032a140cd3aa8cf8fdef09187fd4cab0b028f4e3a697bb2e5547cb0d2f`
  - 17 號目錄原 `SHA256SUMS` sha256 `1a8d67c3886e6426e6e7e436374e94a93d3385b6055b2fc67062bb2af9546851`（本號出具時復核，未改寫）
- **本檔與新增證據雜湊**：寫入後列入同目錄 `SHA256SUMS.addendum`（不寫入原 `SHA256SUMS`）。

本輪只放本機，未 commit，未在 PR／GitHub 留言／review／push。未改其他部門檔案。

---

## 1. 來源與獨立驗證

Grok Bot 宣稱以使用者已登入的 `gh` 唯讀將 artifact 15454414374 下載至 `/workspace/rebuild/main-90e55d61-artifact/`。該目錄屬其他工作樹，安全部**只讀**，未改其內容。安全部不採信轉述數字，以下皆自行重算。

### 1.1 Artifact 與 run 之綁定（未驗證 API，本輪重取）

`GET /repos/444112029012/short-url/actions/runs/46582647201/artifacts` 與 `GET /repos/…/actions/artifacts/15454414374`（HTTP 200，2026-12-01 13:32:39–13:32:45 Asia/Taipei）顯示：

| 欄 | 值 |
|---|---|
| id | 15454414374 |
| name | `go-test-json` |
| size_in_bytes | 16036 |
| expired | false |
| digest | `sha256:084942f65387f7dc2a581e2ee702c3411e593f5ca94b1aa9edccf1c3aea0ee14` |
| created_at | 2026-12-01 13:25:11 Asia/Taipei |
| expires_at | 2026-12-15 13:25:10 Asia/Taipei |
| workflow_run.id | **46582647201** |
| workflow_run.head_sha | **90e55d61aea20d0a6eb021872ae8557a6c6b84ae** |
| workflow_run.head_branch | `main` |

此 digest 與 17 號當時自 artifacts API 及 unit-test log 上傳列記下的官方 digest **逐字相同**。API 回覆複本存於 `l7-artifact/api-artifact-15454414374.json`。

### 1.2 Zip 與 `go-test.json` 自算雜湊

對 `/workspace/rebuild/main-90e55d61-artifact/artifact.zip` 自算：

`sha256 084942f65387f7dc2a581e2ee702c3411e593f5ca94b1aa9edccf1c3aea0ee14`（16036 bytes）

與 17 號／本輪 API 官方 digest **相符**。該 zip 僅含一個檔案 `go-test.json`（zip 目錄記載長度 221809、時間 2026-12-01 05:25 UTC）。安全部自行解壓至 `/workspace/tmp/main-l7-artifact/`，再對解出檔與目錄中預置的 `go-test.json` 做 `cmp`，**位元組相同**。自算：

`go-test.json` sha256 `99efed8c354c0d7eab3a6d3e5d590902c2f54d51e68e9a08c0d599053625eeab`（221809 bytes）

與該目錄 `SHA256SUMS` 所列兩列（zip `084942f6…ee14`、json `99efed8c…eeab`）**相符**（先自算、後對照）。證據複本：`l7-artifact/15454414374-go-test-json.zip`、`l7-artifact/go-test.json`。

`git ls-remote`（2026-12-01 13:32:39 Asia/Taipei）：`refs/heads/main` 仍為 `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（**未再前進**）。

---

## 2. 自行解析 `go-test.json`

口徑與 16 號／CR-007 v0.4 §5.1 L7 相同：**Test 層級**＝同時具有 `Test` 欄與 `Action` ∈ {pass, fail, skip} 的事件（**含子測試**）。頂層＝名稱不含 `/`。套件層（無 `Test` 欄）不計入 L7。`TestCT_*` 計所有以 `TestCT_` 開頭的 `Test` 事件（含子測試）。

本 artifact（910 列，皆可解析）自算結果：

| 口徑 | pass | fail | skip |
|---|---:|---:|---:|
| **Test 層級（含子測試）＝L7 口徑** | **181** | **0** | **0** |
| 其中頂層（名稱不含 `/`） | 106 | 0 | 0 |
| 其中子測試（名稱含 `/`） | 75 | 0 | 0 |
| 套件層（不計入 L7） | 10 | 0 | 1（`internal/ports`，無測試檔、Elapsed 0） |

- **TestCT_***：pass **14**、fail 0、skip 0（頂層 6、子測試 8，皆屬 `TestCT_ERR_01_…` 之子測試）。符合 L7。
- **TestENG011_PerSourceIsolationByPeerAddress**：JSON 中為 pass（Elapsed 0.03s）。17 號已自 CI log 取得 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress (0.06s)`。
- **DATA RACE**：全部 `Output` 中 `DATA RACE`／`WARNING: DATA RACE` 計數為 **0**。
- **`-race`／Go 版本**：本 JSON 事件無 Go 版本欄，輸出亦無 `-race` 字樣。17 號已自 CI log 證實指令為 `go test -race -json ./...`，且同 job L1／L8 為 go1.27.4。
- 事件時間自 `2026-12-01T05:25:04Z` 至 `05:25:08Z`（13:25:04–13:25:08 Asia/Taipei），落在 unit-test job（13:23:57–13:25:15）與 artifact 建立時間（13:25:11）之內，未見與其他 run 錯配。

名稱集合指紋（`Package`＋空白＋`Test`，排序後接換行，再 sha256）：

`fbf1bb17009407486524e1af85ea13dbe32194a810f76c133d04ddb377718b59`

與 CR-007 v0.4 L7 基準指紋 `fbf1bb17…8b59` **相符**。181 組 `(Package, Test)` 與 17 號本機輔證、以及 16 號所核 PR #38 artifact 的名稱集合 **完全相同**（差集為空）。JSON 位元組與 PR #38 那份不同（時間戳等），屬預期，不影響集合比對。

---

## 3. L7 判定與對 17 號的效果

**L7：PASS**（綁定 main／merge `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`、run 46582647201、artifact 15454414374、zip digest `sha256:084942f65387f7dc2a581e2ee702c3411e593f5ca94b1aa9edccf1c3aea0ee14`）。

17 號將本 run 的 L7 標為待證，條件為對該 artifact（同一官方 digest）核對測試層級 0 fail、0 skip、pass＝181，且 TestCT_* pass 14。**該待證已結案、條件已滿足。** 17 號其餘已 PASS 項（S3 之 39 號原文條件，以及 L1、L3、L4、L5、L6、L8）不因本號而撤回。L2 仍只記錄（ubuntu26 前綴）。

因此：

**CR-007 合併後 S3，含 CR v0.4 §5.1 所要求之 L1～L8，全部完成。**

仍待後續、且不阻擋本號對 S3／L1～L8 的結案（17 號 §3.2／§7 原結論維持）：

- **S4** G404 金絲雀：須**使用者本人核准**後方可由維運觸發，最遲約 2026-12-08 13:23:50 Asia/Taipei；安全部覆核。本號不構成推送核准。
- **S5** 文件：03 號 §2、01-ci-pipeline §2.1 改 1.27.4，並註記 SCR-053 與 15 號 O1（S3 之後即可；等 S4 亦接受）。
- **S6** G5 部署清單改為正式建置 Go＝CI 1.27.4（G5 前，維運）。
- **S8** PR #37 以一般 merge（不 rebase）同步 `90e55d61` 後重取四綠。
- **S9** 於後續文件結案 SCR-053（S2 與 S3 之 `GOTOOLCHAIN: local` 均已證實）。

本意見僅是安全部對合併後 L7 的結案，**不是**金絲雀或 PR #37 的核准。後續動作由使用者本人決定，轉述不得取代。GO-2026-6859 在 main 已關閉之判斷（17 號 §4）維持。

---

## 4. 失效條款

本號隨 17 號失效而失效。此外，若補存之 artifact 複本被改寫、無法再對照官方 digest `sha256:084942f6…ee14`，或對同一 sha 重跑之 L7 計數與本號不同，本號對 L7／「L1～L8 全部完成」的表述即失效，須重做書面。17 號正文不改寫；其「L7 待證」句由本號取代。若本號與 17 號就 L7 衝突，以本號為準，其餘仍以 17 號為準。
