# 23 號：安全部對 PR #37 合併後 L7（main push run artifact `go-test-json`）之增補與結案

- **編號**：23 號（安全部增補書面；結案 22 號之 L7 待證）
- **性質**：對 22 號的增補。**不取代、不修改** 22 號正文或其 `SHA256SUMS`。本號只補 main push run 46599040301 的 L7 CI artifact 核對，並依結果更新合併後「L7 是否 PASS」的表述。另記錄一則與合併程序有關的資訊項（ruleset bypass），不改變 L7 判定。
- **出具**：安全部
- **出具時間**：2026-12-01 15:47:41 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 15:44 Grok Bot 轉述，記為 **relayed**。轉述不得取代使用者本人決定；下列數字與雜湊均為安全部自算，非照抄。
- **綁定**：merge／main `f2b13c863a25ee9fa6fef813fefea51c789c8e86`，run **46599040301**（event=`push`、`head_branch=main`、該 run 的 `head_sha` 同為上述 sha），artifact **15462368975**（名稱 `go-test-json`）。
- **對照書面**：
  - 22 號 sha256 `f32c396240228f61452eea7a349a8ab6507442f387a3b8141535f2aba2b8d3c4`
  - 22 號目錄原 `SHA256SUMS` sha256 `ebdec8c65153626f0620ffca9b088edac0c846984e108fe2a3d44b226460c911`（本號出具時復核，未改寫）
  - 18 號（main `90e55d61` L7 結案，基準指紋 `fbf1bb17…8b59`、181／0／0）sha256 `ed34b3235611f745b30c7fffe71d9c0a33cbd519975172064a8a0a3c865ac0e6`
  - 21 號（PR #37 head `158d22f1` L7 結案，全集合指紋 `adbb2e22…62ae`、189／0／0）sha256 `4c07173d04c1e726ce1a7f679fb9db216b9e9f38e57e93b48ab6b815b7c6054d`（本號只讀該檔，未改寫 `evidence/pr37-158d22f1/`）
- **本檔與新增證據雜湊**：寫入後列入同目錄 `SHA256SUMS.addendum`（不寫入原 `SHA256SUMS`）。

本輪只放本機，未 commit，未在 PR／GitHub 留言／review／approve／merge／push。未改 03、39 號、README，亦未改 22 號或其原 SUMS。未改其他部門檔案。未改 Grok Bot 提供的下載目錄。

---

## 1. 來源與獨立驗證

Grok Bot 宣稱以使用者已登入的 `gh` 唯讀將 artifact 15462368975 下載至 `/workspace/rebuild/main-f2b13c86-artifact/`。該目錄屬其他工作樹，安全部**只讀**，未改其內容。安全部不採信轉述數字，以下皆自行重算。

### 1.1 Artifact 與 run 之綁定（未驗證 API，本輪重取）

`GET /repos/444112029012/short-url/actions/artifacts/15462368975` 與 `GET /repos/…/actions/runs/46599040301/artifacts`（HTTP 200，2026-12-01 15:45:15 之後本輪重取）顯示：

| 欄 | 值 |
|---|---|
| id | 15462368975 |
| name | `go-test-json` |
| size_in_bytes | 16499 |
| expired | false |
| digest | `sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc` |
| created_at | 2026-12-01 15:32:16 Asia/Taipei |
| expires_at | 2026-12-15 15:32:15 Asia/Taipei |
| workflow_run.id | **46599040301** |
| workflow_run.head_sha | **f2b13c863a25ee9fa6fef813fefea51c789c8e86** |
| workflow_run.head_branch | `main` |

此 digest 與 22 號當時自 artifacts API 及 unit-test log 上傳列記下的官方 digest **逐字相同**。本輪 API 回覆複本存於 `l7-artifact/api-artifact-15462368975.json`。

### 1.2 Zip 與 `go-test.json` 自算雜湊

對 `/workspace/rebuild/main-f2b13c86-artifact/artifact.zip` 自算：

`sha256 00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc`（16499 bytes）

與 22 號／本輪 API 官方 digest **`sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc` 相符**。該 zip 僅含一個檔案 `go-test.json`（zip 目錄記載長度 228565、時間 2026-12-01 07:32:12 UTC，即 15:32:12 Asia/Taipei）。安全部自行解壓至 `/workspace/tmp/main-f2b13c86-l7-artifact/`，再對解出檔與該下載目錄中預置的 `go-test.json` 做 `cmp`，**位元組相同**。自算：

`go-test.json` sha256 `b1e607969a4054a54639a8c34dbf784353134e76169465db25c5a298d621a6ef`（228565 bytes）

與轉述宣稱及該目錄 `SHA256SUMS` 所列兩列（zip `00a8ab47…31cc`、json `b1e60796…a6ef`）**相符**（先自算、後對照）。證據複本：`l7-artifact/15462368975-go-test-json.zip`、`l7-artifact/go-test.json`。

`git ls-remote`（2026-12-01 15:45:34 Asia/Taipei，出具前復核 15:47:00 仍同）：`refs/heads/main`＝`f2b13c863a25ee9fa6fef813fefea51c789c8e86`（**未再前進**）。

---

## 2. 自行解析 `go-test.json`

口徑與 16／18／21 號及 CR-007 v0.4 §5.1 L7 相同：**Test 層級**＝同時具有 `Test` 欄與 `Action` ∈ {pass, fail, skip} 的事件（**含子測試**）。頂層＝名稱不含 `/`。套件層（無 `Test` 欄）不計入 L7。`TestCT_*` 計所有以 `TestCT_` 開頭的 `Test` 事件（含子測試）。`TestUTHR405Allow` 相關＝名稱為 `TestUTHR405Allow` 或其以 `TestUTHR405Allow/` 開頭的子測試。

本 artifact（942 列，皆可解析）自算結果：

| 口徑 | pass | fail | skip |
|---|---:|---:|---:|
| **Test 層級（含子測試）＝L7 口徑** | **189** | **0** | **0** |
| 其中頂層（名稱不含 `/`） | 107 | 0 | 0 |
| 其中子測試（名稱含 `/`） | 82 | 0 | 0 |
| 套件層（不計入 L7） | 10 | 0 | 1（`internal/ports`，無測試檔、Elapsed 0） |

相對 main `90e55d61` 的 L7 基準 181／0／0（頂層 106、子測試 75；18 號）：本 artifact 恰多 **8** 筆，皆為 `TestUTHR405Allow` 相關（頂層 1＋子測試 7，全部 pass）：

- `TestUTHR405Allow`
- `TestUTHR405Allow/health_static+param_overlap`
- `TestUTHR405Allow/health_QUERY_(chi_v5.4.0_known_method)`
- `TestUTHR405Allow/health_PUT`
- `TestUTHR405Allow/create_route_DELETE`
- `TestUTHR405Allow/create_route_GET`
- `TestUTHR405Allow/stats_route_POST`
- `TestUTHR405Allow/redirect_route_DELETE`

其他：

- **TestCT_***：pass **14**、fail 0、skip 0（頂層 6、子測試 8）。與 18／21 號相同，符合 L7。
- **TestENG011_PerSourceIsolationByPeerAddress**：JSON 中為 pass（Elapsed 0.02s）。22 號已自 CI log 取得 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress (0.03s)`。
- **DATA RACE**：全部 `Output` 中 `DATA RACE`／`WARNING: DATA RACE` 計數為 **0**。
- **`-race`／Go 版本**：本 JSON 事件無 Go 版本欄，輸出亦無 `-race` 字樣。22 號已自 CI log 證實指令為 `go test -race -json ./...`，且同 job L1／L8 為 go1.27.4。
- 事件時間自 `2026-12-01T07:32:10Z` 至 `07:32:13Z`（15:32:10–15:32:13 Asia/Taipei），落在 unit-test job（15:31:26–15:32:18）與 artifact 建立時間（15:32:16）之內，亦落在 22 號所記「go test (-race, JSON)」步驟（15:31:43–15:32:14）之內，未見與其他 run 錯配。

名稱集合指紋（`Package`＋空白＋`Test`，僅 pass，排序後接換行，再 sha256）：

- 全部 189 筆：`adbb2e22bbbcd5f3b27103e7e0ee68e99f43122c16477eb920272b9d66fd62ae`，與 21 號對 PR #37 head `158d22f1` 所載全集合指紋 **相符**
- **去掉 `TestUTHR405Allow` 相關 8 筆後（181 筆）**：`fbf1bb17009407486524e1af85ea13dbe32194a810f76c133d04ddb377718b59`，與 18 號／CR v0.4 基準指紋 `fbf1bb17…8b59` **相符**

此與 22 號已查證「`f2b13c86` 與 `158d22f1` 樹相同」一致：L7 名稱集合應與該 head 相同，扣掉新測試後應回到合併前 main 基準。JSON 位元組與 21 號那份不同（時間戳等），屬預期，不影響集合比對。

轉述之 zip digest、`go-test.json` sha256、189 pass／0 fail／0 skip，**均與自算相符**。

---

## 3. L7 判定與對 22 號的效果

**L7：PASS**（綁定 merge／main `f2b13c863a25ee9fa6fef813fefea51c789c8e86`、run 46599040301、artifact 15462368975、zip digest `sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc`）。

22 號將本 run 的 L7 標為待證，條件為對該 artifact（同一官方 digest）核對測試層級計數。**該待證已結案、條件已滿足。** 22 號其餘已 PASS 項（四綠、L1、L3、L4、L5 新記錄基準 58／7554／0／0、L6、L8、gitleaks，以及 S6 記錄基準已重取）不因本號而撤回。L2 仍只記錄（ubuntu26 前綴）。

因此：綁定本 sha／本 run 時，**L1～L8 已全部完成**（L2 仍只記錄、不作判定）。S6 之 G5 清單改版、S5 文件 PR（含 03 號是否改寫 L5 基準寫法）仍為待後續，不阻擋本號對 L7 的結案；22 號 §5、§8 原表述維持。

本意見僅是安全部對合併後 L7 的結案，**不是**部署或文件 PR 核准。後續動作由使用者本人決定，轉述不得取代。

---

## 4. 資訊項：PR #37 合併之 ruleset bypass（轉述；程序交審查部）

Grok Bot 轉述：PR #37 合併走了 ruleset bypass，rule suite **5477410739**，已交審查部判定。此節為**資訊項**，不改變 §3 的 L7 PASS。

安全部以未驗證 API 嘗試讀取該 rule suite：

`GET /repos/444112029012/short-url/rulesets/rule-suites/5477410739` 回 **HTTP 401**（`Requires authentication`）。同路徑列表端點亦 401。本輪無法自 API 核對 bypass 是否發生、套用哪一條 ruleset、或 bypass 理由。HTTP 回應存於 `l7-artifact/api-rule-suite-5477410739-unauth.txt`。

另查公開的 `GET /repos/…/issues/37/events`：可見 `merged`（2026-12-01 15:31:19 Asia/Taipei，actor `444112029012`，`commit_id`＝`f2b13c86…`）與 `closed`，**無** bypass／rule suite 欄位，亦無法由此證實或否定轉述。故本項標為**轉述，待證**（審查部或持有權限者可讀該 rule suite 後自行判定）。

**安全觀點（技術範圍，非程序裁定）：**

- 22 號已查證：merge `f2b13c86` 的 tree 與已四綠、且 21 號已將安全部結論改為「無條件支持合併」的 head `158d22f1` **相同**。
- 合併後 main push run 46599040301 四項 required checks 全綠；本號將該 run 的 L7 結為 PASS，名稱集合與 `158d22f1` 全集合指紋相同。
- 因此，就合併進 main 的**樹與本 run 實測結果**而言，技術風險相對「合併該已核 head」**未增加**。

**程序是否合規由審查部判定**，安全部不代為結論。安全部建議：若確有 ruleset bypass，應有**使用者本人書面理由**留存（轉述或代理同意不足）；本號不構成對 bypass 的追認或反對。

---

## 5. 失效條款

本號隨 22 號失效而失效。此外：

1. `refs/heads/main` 不再是 `f2b13c863a25ee9fa6fef813fefea51c789c8e86`。
2. 補存之 artifact 複本被改寫、無法再對照官方 digest `sha256:00a8ab47edef4403876253d8e3b59822c88ffc26ebf3d71ec75c44fbb3cd31cc`，或對同一 sha 重跑之 L7 計數／名稱集合指紋與本號不同。
3. 四項 required checks 或 ruleset 被改弱，或工具鏈被回滾以致 GO-2026-6859 再現。

出現任一情形，本號對 L7／「L1～L8 全部完成」的表述即失效，須重做書面。22 號正文不改寫；其「L7 待證」句由本號取代。若本號與 22 號就 L7 衝突，以本號為準，其餘仍以 22 號為準。§4 資訊項隨審查部對該 rule suite 的查證而可被證實或修正，不單獨使 L7 結案失效。
