# 21 號：安全部對 PR #37 同步後 L7（run artifact `go-test-json`）之增補與結案

- **重編註記**：2026-12-01 15:39:03 Asia/Taipei（CST，UTC+8）（取值自本機 `date`：Tue Dec  1 15:39:03 CST 2026）。本檔原檔名為 `20-security-addendum-PR37-L7-artifact.md`，原 sha256 `72e753215fd704170bb6ea40628d641087c6ad95eea5c945fb8f7fbd7799c391`；原同目錄 `SHA256SUMS.addendum` sha256 `f8ed389b8b46784ae1547e6b4cefa49200066918823c828da10df0d0c3e96cc1`。因與 canary 目錄之 20 號（`evidence/canary-de0d3225/20-security-signoff-CR-007-G404-canary.md`，sha256 `eb8ced3384b6f9a4b8d04411f166161f73b444fbe2c4fd45227eba2736df1f39`）編號重複，故改為 21 號並更名為本檔。除編號與本註記外，實質內容未變。
- **編號**：21 號（安全部增補書面；結案 19 號之 L7 待證）。檔名依 16／18 號慣例，不用 19a。
- **性質**：對 19 號的增補。**不取代、不修改** 19 號正文或其 `SHA256SUMS`。本號只補 PR #37 head `158d22f1`、run 46590572090 的 L7 CI artifact 核對，並依結果更新對該 head／run 是否無條件支持合併的表述。
- **出具**：安全部
- **出具時間**：2026-12-01 14:40:26 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 14:39 Grok Bot 轉述，記為 **relayed**。轉述不得取代使用者本人決定；下列數字與雜湊均為安全部自算，非照抄。
- **綁定**：head `158d22f17be9b9ff813c70ebd96800bbd617c343`，base／main `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`，run **46590572090**（event=`pull_request`、該 run 的 `head_sha` 同為上述 head），artifact **15458303885**（名稱 `go-test-json`）。
- **對照書面**：
  - 19 號 sha256 `a67125ede0d000d8d0cf2b5355d2bd7e92ab69076ea583f6a496880e80653fac`
  - 19 號目錄原 `SHA256SUMS` sha256 `22bda2f7fea20bb1583f95ae4724a6bdc9db45a1ccbacd9e11437074147d7d58`（本號出具時復核，未改寫）
- **本檔與新增證據雜湊**：寫入後列入同目錄 `SHA256SUMS.addendum`（不寫入原 `SHA256SUMS`）。

本輪只放本機，未 commit，未在 PR／GitHub 留言／review／approve／merge／push。未改其他部門檔案。未改 Grok Bot 提供的下載目錄。

---

## 1. 來源與獨立驗證

Grok Bot 宣稱以使用者已登入的 `gh` 唯讀將 artifact 15458303885 下載至 `/workspace/rebuild/pr37-158d22f1-artifact/`。該目錄屬其他工作樹，安全部**只讀**，未改其內容。安全部不採信轉述數字，以下皆自行重算。

### 1.1 Artifact 與 run 之綁定（未驗證 API，本輪重取）

`GET /repos/444112029012/short-url/actions/artifacts/15458303885` 與 `GET /repos/…/actions/runs/46590572090/artifacts`（HTTP 200，2026-12-01 14:40:03–14:40:08 Asia/Taipei）顯示：

| 欄 | 值 |
|---|---|
| id | 15458303885 |
| name | `go-test-json` |
| size_in_bytes | 16689 |
| expired | false |
| digest | `sha256:e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43` |
| created_at | 2026-12-01 14:28:45 Asia/Taipei |
| expires_at | 2026-12-15 14:28:44 Asia/Taipei |
| workflow_run.id | **46590572090** |
| workflow_run.head_sha | **158d22f17be9b9ff813c70ebd96800bbd617c343** |
| workflow_run.head_branch | `test/ENG-020-405-allow-header` |

此 digest 與 19 號當時自 artifacts API 及 unit-test log 上傳列記下的官方 digest **逐字相同**。API 回覆複本存於 `l7-artifact/api-artifact-15458303885.json`。

### 1.2 Zip 與 `go-test.json` 自算雜湊

對 `/workspace/rebuild/pr37-158d22f1-artifact/artifact.zip` 自算：

`sha256 e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43`（16689 bytes）

與 19 號／本輪 API 官方 digest **`sha256:e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43` 相符**。該 zip 僅含一個檔案 `go-test.json`（zip 目錄記載長度 228614、時間 2026-12-01 06:28 UTC）。安全部自行解壓至 `/workspace/tmp/pr37-158d22f1-l7/`，再對解出檔與該目錄中預置的 `go-test.json` 做 `cmp`，**位元組相同**。自算：

`go-test.json` sha256 `194beac10edd93ad4f890fadee528827576b869d6e7ca3665a8bbeeb241f86b3`（228614 bytes）

與轉述宣稱及該目錄 `SHA256SUMS` 所列兩列（zip `e5c8bde1…3e43`、json `194beac1…86b3`）**相符**（先自算、後對照）。證據複本：`l7-artifact/15458303885-go-test-json.zip`、`l7-artifact/go-test.json`。

`git ls-remote`（2026-12-01 14:40:08 Asia/Taipei）：`refs/heads/main` 仍為 `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（**未再前進**）；`refs/pull/37/head` 與 `refs/heads/test/ENG-020-405-allow-header` 仍為 `158d22f17be9b9ff813c70ebd96800bbd617c343`。

---

## 2. 自行解析 `go-test.json`

口徑與 16／18 號及 CR-007 v0.4 §5.1 L7 相同：**Test 層級**＝同時具有 `Test` 欄與 `Action` ∈ {pass, fail, skip} 的事件（**含子測試**）。頂層＝名稱不含 `/`。套件層（無 `Test` 欄）不計入 L7。`TestCT_*` 計所有以 `TestCT_` 開頭的 `Test` 事件（含子測試）。`TestUTHR405Allow` 相關＝名稱為 `TestUTHR405Allow` 或其以 `TestUTHR405Allow/` 開頭的子測試。

本 artifact（942 列，皆可解析）自算結果：

| 口徑 | pass | fail | skip |
|---|---:|---:|---:|
| **Test 層級（含子測試）＝L7 口徑** | **189** | **0** | **0** |
| 其中頂層（名稱不含 `/`） | 107 | 0 | 0 |
| 其中子測試（名稱含 `/`） | 82 | 0 | 0 |
| 套件層（不計入 L7） | 10 | 0 | 1（`internal/ports`，無測試檔、Elapsed 0） |

相對 main `90e55d61` 的 L7 基準 181／0／0（頂層 106、子測試 75）：本 artifact 恰多 **8** 筆，皆為 `TestUTHR405Allow` 相關（頂層 1＋子測試 7，全部 pass）：

- `TestUTHR405Allow`
- `TestUTHR405Allow/health_static+param_overlap`
- `TestUTHR405Allow/health_QUERY_(chi_v5.4.0_known_method)`
- `TestUTHR405Allow/health_PUT`
- `TestUTHR405Allow/create_route_DELETE`
- `TestUTHR405Allow/create_route_GET`
- `TestUTHR405Allow/stats_route_POST`
- `TestUTHR405Allow/redirect_route_DELETE`

其他：

- **TestCT_***：pass **14**、fail 0、skip 0（頂層 6、子測試 8）。與 main／16／18 號相同，符合 L7。
- **TestENG011_PerSourceIsolationByPeerAddress**：JSON 中為 pass（Elapsed 0.03s）。19 號已自 CI log 取得 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress`。
- **DATA RACE**：全部 `Output` 中 `DATA RACE`／`WARNING: DATA RACE` 計數為 **0**。
- **`-race`／Go 版本**：本 JSON 事件無 Go 版本欄，輸出亦無 `-race` 字樣。19 號已自 CI log 證實指令為 `go test -race -json ./...`，且同 job L1／L8 為 go1.27.4。
- 事件時間自 `2026-12-01T06:28:39Z` 至 `06:28:42Z`（14:28:39–14:28:42 Asia/Taipei），落在 unit-test job（14:27:30–14:28:47）與 artifact 建立時間（14:28:45）之內，未見與其他 run 錯配。

名稱集合指紋（`Package`＋空白＋`Test`，僅 pass，排序後接換行，再 sha256）：

- 全部 189 筆：`adbb2e22bbbcd5f3b27103e7e0ee68e99f43122c16477eb920272b9d66fd62ae`
- **去掉 `TestUTHR405Allow` 相關 8 筆後（181 筆）**：`fbf1bb17009407486524e1af85ea13dbe32194a810f76c133d04ddb377718b59`，與 main L7／CR v0.4 基準指紋 `fbf1bb17…8b59` **相符**

與 19 號本機輔證（`local-aux/go-test.json`，非 CI）比對：Test 層級同為 **189／0／0**，TestCT_* 14，`TestUTHR405Allow` 相關 8，名稱集合指紋完全相同（差集為空）。JSON 位元組不同（時間戳等），屬預期，不影響集合比對。

轉述之 zip digest、`go-test.json` sha256、189 pass／0 fail／0 skip、`TestUTHR405Allow` 相關 pass 8，**均與自算相符**。

---

## 3. L7 判定與對 19 號的效果

**L7：PASS**（綁定 head `158d22f17be9b9ff813c70ebd96800bbd617c343`、base／main `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`、run 46590572090、artifact 15458303885、zip digest `sha256:e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43`）。

19 號將本 run 的 L7 標為待證，並將對 PR #37 的結論寫成「有條件支持合併」，條件為對該 artifact（同一官方 digest）獨立驗證測試層級計數。**該待證已結案、條件已滿足。** 19 號其餘已 PASS 項（同步方式、diff 範圍、安全審查、四綠、L1、L4、L5／QA-5、L6、L8、gitleaks、S8 同步與重取四綠）不因本號而撤回。

因此：

**安全部對 PR #37 本 head／本 run 的結論改為「無條件支持合併」。**

S4／S5／S6／S9 仍為待後續，不阻擋本號對 L7 與合併意見的結案（19 號原表述維持）：

- **S4** G404 金絲雀：須**使用者本人核准**後方可由維運觸發；本號不構成推送核准。
- **S5** 文件：03 號 §2、01-ci-pipeline §2.1 改 1.27.4，並註記 SCR-053、15 號 O1，以及 19 號 §5.3 關於 L5 Files／Lines 基準勿寫死、合併後改取新 main run 的建議。
- **S6** G5 部署清單改為正式建置 Go＝CI 1.27.4（G5 前，維運）。
- **S9** 於後續文件結案 SCR-053。
- S8 文義上的「再合」是合併動作本身，**尚未發生**（PR 仍 open）。本號支持的是「在本 head／本 run 仍有效的前提下」的合併意見，不是已經合併。

本意見僅是安全部意見。**合併由使用者本人決定，轉述不得取代。**

---

## 4. 失效條款

本號隨 19 號失效而失效。此外：

1. `refs/pull/37/head` 或分支 `test/ENG-020-405-allow-header` 不再是 `158d22f17be9b9ff813c70ebd96800bbd617c343`。
2. `refs/heads/main` 或 PR base 不再是 `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`。
3. 補存之 artifact 複本被改寫、無法再對照官方 digest `sha256:e5c8bde174d699dc3cc0f1af76e41f8e99cd3f591f604156cecc9010575f3e43`，或對同一 sha 重跑之 L7 計數與本號不同。
4. 四項 required checks 或 ruleset 被改弱，或工具鏈被回滾以致 GO-2026-6859 再現。

出現任一情形，本號對 L7／「無條件支持合併」的表述即失效，須重做書面。19 號正文不改寫；其「L7 待證」與「有條件支持合併」句由本號取代。若本號與 19 號就 L7 或合併條件衝突，以本號為準，其餘仍以 19 號為準。
