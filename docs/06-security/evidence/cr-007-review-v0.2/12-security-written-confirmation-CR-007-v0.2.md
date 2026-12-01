# 安全部對維運 CR-007 v0.2 的書面確認（回應審查部 CR007-R2 (c)）

---
文件：安全部對維運 CR-007 v0.2 正文與目錄 SHA256SUMS 的書面確認
版本：v1.0
狀態：安全部本人出具；只綁定下列雜湊。同意進入審查部複審／使用者簽核。**不是**可合併、可推送、可開 PR、可推金絲雀的核准
負責角色：安全部
專案代號：SHORTURL
對應：審查部紀錄 `/workspace/review-CR007-v0.2-recheck-01-2026-11-19.md` 必改 CR007-R2 第 (c) 項
出具時間：2026-11-19 17:03:01（Asia/Taipei，UTC+8，取自 `date`）
綁定：
- CR-007 v0.2 正文 `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.2.md` sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`（461 行）
- 維運目錄 SHA256SUMS `/workspace/rebuild/cr-007/SHA256SUMS` sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`（74 列、64 筆校驗）
- patch `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4.patch` sha256 `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e`
- `ci-devsecops.proposed.yml` sha256 `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775`
- `go.mod.proposed` sha256 `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77`
- 擬議 commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`（parent `00fedc2d131b58e23961df6f410776fc39dd280f`，4 檔：`.github/workflows/ci-devsecops.yml`、`go.mod`、`README.md`、`README.en.md`）
以上雜湊為安全部於 2026-11-19 17:02:42（Asia/Taipei，UTC+8，取自 `date`）自行重算；commit 以 `git -C /workspace/ops-cr007 rev-parse ci/CR-007-go-1.27.4` 當下讀取。檔末 §6 再列一次自算結果。
---

## 1. 範圍聲明

本書面由安全部本人出具，只是對 **CR-007 文件 v0.2**（上列正文與 SUMS，以及未改的 patch／proposed／go.mod.proposed／commit）的書面結論：確認 39 號 §10 第 1～11 項對該 v0.2 仍成立，並明確表示接受 L1／L8 將 `GOTOOLCHAIN='local'` 升為判定。據此**同意進入審查部複審／使用者簽核**。

本書面**不是**可合併、可推送、可開 PR、可推金絲雀分支的核准。這些行為須使用者本人核准，並綁定當時完整 SHA。任何轉述（含 t432s1679）都不得取代該核准。本書面也**不是**對尚未存在的 PR head 的合併前書面確認；該確認須在 S2 對實際 PR head 另出具，head 一變即作廢。

若 CR v0.2 正文、維運目錄 SHA256SUMS、patch、`ci-devsecops.proposed.yml`、`go.mod.proposed`、或 commit `9703390518f25e162a9d2a7d17bd62d5b0bea120` **任一改變**，本書面即失效，須重新出具。

## 2. §10 第 1～11 項對 CR-007 v0.2 仍成立

依據：

- 安全部對 CR-007 v0.2 的複核意見 `docs/06-security/evidence/cr-007-review-v0.2/11-security-review-CR-007-v0.2.md`，自算 sha256 `2ed94afce1bb7dcc4bf137147a89596555a7f8e2bf97ab38ed2990e8c03e42d8`（2026-11-19 17:02:42，Asia/Taipei，UTC+8）
- 39 號現行檔（v0.3，D-25 檔名仍為 `39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`），自算 sha256 `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`（同次）
- 上一輪 §10 檢查清單 `docs/06-security/evidence/cr-007-review/12-section10-checklist.txt`，自算 sha256 `b73162294693776b9abaabcf42f72a4ec5f0eceaaa49fb686bd701ff42faa4e7`

查證：patch、`ci-devsecops.proposed.yml`、`go.mod.proposed`、commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`（parent `00fedc2d131b58e23961df6f410776fc39dd280f`，4 檔）的雜湊與 v0.1 核對時相同（見檔頭與 §6）。因此上一輪對本體範圍的核對沿用，未重做完整 patch 範圍比對。v0.2 相對 v0.1 的差異在 CR **文件**（條件加嚴或補基準，未放寬門檻），不在擬議本體。

結論：39 號 §10 第 1～11 項對 CR-007 **v0.2** 仍成立，分項如下（結果與 v0.1 核對時相同；第 5 項仍為設計與本機模擬 PASS、CI／L8 待實測）。

| # | 檢查項（要旨） | 對 v0.2 的結論 |
|---|---|---|
| 1 | 草稿使用編號 CR-007；類型為標準變更 | **仍成立（PASS）** |
| 2 | 擬議 go.mod 僅將 `go` 行改為 `1.27.4`，無 toolchain 行，模組圖無夾帶升級 | **仍成立（PASS）**。`go.mod.proposed` 雜湊未變 |
| 3 | 擬議 workflow：三處 `go-version: "1.27.4"`；`check-latest: false`；setup-go SHA 未改；gosec 安裝與 h1 比對未改 | **仍成立（PASS）**。proposed.yml 雜湊未變 |
| 4 | 三個 Go job 皆設 `GOTOOLCHAIN: local`（或等價、且覆蓋相同範圍） | **仍成立（PASS）**。job 層級設定未變 |
| 5 | 是否補上 Go 版本斷言步驟；若有，失敗條件是否足夠（不是 go1.27.4 即失敗） | **仍成立（PASS：設計與本機模擬；待實測：CI／L8）**。斷言步驟已在未改的 patch 內 |
| 6 | 未放寬 §4 門檻、未改 job 名、未把 required check 改為可略過、未改 ruleset | **仍成立（PASS）**。v0.2 文件亦未放寬這些門檻 |
| 7 | 範圍符合 S1；同一 commit 包含 go.mod 與三處 setup-go（及 GOTOOLCHAIN） | **仍成立（PASS，附說明）**。commit 仍為 4 檔，兩個 README 只改第 16 行釘版句，符合 S1 允許的附帶文件 |
| 8 | 回滾說明清楚（含 GOTOOLCHAIN） | **仍成立（PASS）** |
| 9 | G404 金絲雀計畫符合 S4（含「推分支前須使用者核准」） | **仍成立（PASS）**。v0.2 已補樣本路徑與 sha256；分支尚未建立 |
| 10 | 文件影響清單含 03 號、01-ci-pipeline、根目錄 README、G5 清單（S5／S6），且不改寫歷史 evidence | **仍成立（PASS，附建議）**。S5 時點仍待確認（03／01 可在 S3 後，等 S4 亦接受） |
| 11 | 安全部對擬議檔做 `sha256sum` 核對 | **仍成立（PASS）**。本輪對 v0.2 正文與更新後 SUMS 再自算，與宣稱相符；本體檔雜湊與 v0.1 相同 |

## 3. 安全部接受 L1／L8 將 GOTOOLCHAIN='local' 升為判定

**安全部接受 L1／L8 將三個 Go job 的 setup-go 環境輸出 `GOTOOLCHAIN='local'` 升為判定。**

說明（查證與判斷分開）：

- 查證：CR v0.2 §5.1 L1（第 229 行）與 L8（第 236 行）要求三個 Go job 的 setup-go 環境輸出必須是 `GOTOOLCHAIN='local'`（基準 main run 41777183872 為 `'auto'`；任一 job 仍為 `'auto'` 或不為 `'local'` 即不通過）。取值為既有 setup-go 環境輸出，不是新的 `go env GOTOOLCHAIN` 步驟，也不要求新增 workflow 步驟。既有 patch `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e` 已在三個 Go job 設 job 層級 `GOTOOLCHAIN: local`，此判定不超出該 patch，也不超出 39 號 S1。
- 判斷：此寫法較 39 號 v0.2 §11 舊寫法「記錄 `GOTOOLCHAIN`」更嚴，但與 S3（須使 `GOTOOLCHAIN=local` 生效）及 S9（結案前須在 S2、S3 證實）相容，可以接受，不構成退回或必改，也無需改 patch。
- 殘餘風險：若未來 setup-go 不再列印該欄，L1 可能在環境其實正確時誤失敗。此項待 CI 實測，不事先改 workflow。
- 文件同步：39 號 v0.3（現行檔 sha256 `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`）已把 §11 的「記錄」改為「判定」，與 CR v0.2 L1／L8 一致。此為用詞同步，不改 S1～S9 的實質條件。

## 4. 待 CI 實測清單

下列與 39 號 v0.3 §11 一致，本機結果不能代替：

- L1：三個 Go job 為 go1.27.4，且 setup-go 環境輸出為 `GOTOOLCHAIN='local'`
- L3：完整 log 不得出現把工具鏈切到非 1.27.4 的 `switching to go`／`downloading go1.`
- L4～L7：gosec h1、Issues／Nosec／Files／Lines（L5 基準 57／7485／0／0 已由維運 log 副本取證）、govulncheck（含 GO-2026-6859 消失）、unit-test（L7 須用 **CI artifact** 核對；181 僅為品保本機暫定基準，該 run artifact 已過期）
- L8：斷言步驟成功，且 setup-go 環境輸出為 `GOTOOLCHAIN='local'`
- 四項 required checks 全綠

通過後安全部再出具綁定該 PR head 的書面確認；head 一變即作廢。

## 5. 效力

本書面只綁定檔頭所列 CR v0.2 正文、維運目錄 SHA256SUMS、patch、proposed.yml、go.mod.proposed 與 commit。任一改變即失效，須重新出具。推送、開 PR、合併、推金絲雀分支仍須使用者本人核准；轉述不得取代。

## 6. 引用檔案路徑與自算 sha256

下列為安全部於 2026-11-19 17:02:42 及 17:03:01（Asia/Taipei，UTC+8，取自 `date`）自行重算，不是照抄他件。commit 以 `git -C /workspace/ops-cr007 rev-parse` 讀取。同一次亦執行 `sha256sum -c /workspace/rebuild/cr-007/SHA256SUMS`：64 筆全部 OK。

| 路徑 | 自算 sha256 |
|---|---|
| `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.2.md` | `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121` |
| `/workspace/rebuild/cr-007/SHA256SUMS` | `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25` |
| `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4.patch` | `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e` |
| `/workspace/rebuild/cr-007/ci-devsecops.proposed.yml` | `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775` |
| `/workspace/rebuild/cr-007/go.mod.proposed` | `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77` |
| commit `ci/CR-007-go-1.27.4`（`/workspace/ops-cr007`） | `9703390518f25e162a9d2a7d17bd62d5b0bea120`（parent `00fedc2d131b58e23961df6f410776fc39dd280f`） |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/11-security-review-CR-007-v0.2.md` | `2ed94afce1bb7dcc4bf137147a89596555a7f8e2bf97ab38ed2990e8c03e42d8` |
| `/workspace/projects/short-url/docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`（現行 v0.3） | `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a` |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review/12-section10-checklist.txt` | `b73162294693776b9abaabcf42f72a4ec5f0eceaaa49fb686bd701ff42faa4e7` |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review/SHA256SUMS` | `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5` |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/SHA256SUMS`（原清單，本確認未列入、亦未改） | `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b` |
| `/workspace/projects/short-url/docs/06-security/evidence/go-2026-6859/SHA256SUMS` | `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f` |
| `/workspace/review-CR007-v0.2-recheck-01-2026-11-19.md` | `ae633277767afac3bef5e10de1b1b97d8a4a3cf4989ae8dd56e3d22107007495` |

本檔自身 sha256 見同目錄 `SHA256SUMS.addendum`（不寫入本檔，以免循環；亦不改原 `SHA256SUMS`）。
