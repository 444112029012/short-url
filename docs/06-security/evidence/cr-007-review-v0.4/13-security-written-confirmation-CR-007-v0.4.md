# 安全部對維運 CR-007 v0.4 的書面確認

---
文件：安全部對維運 CR-007 v0.4 正文與目錄 SHA256SUMS 的書面確認
版本：v1.0
狀態：安全部本人出具。12 號已因 v0.4 失效，由本件取代。同意進入審查部複審／使用者簽核。**不是**可合併、可推送、可開 PR、可推金絲雀的核准
負責角色：安全部
專案代號：SHORTURL
對應：12 號失效條款（該檔第 27、80 行）已觸發；審查部裁示須由安全部本人出具綁當時正文與當時 SUMS 的書面
出具時間：2026-12-01 10:27:54（Asia/Taipei，UTC+8，取自 `date`）
綁定（下列雜湊為安全部於 2026-12-01 10:26:29～10:26:35 自行重算，commit 以 `git -C /workspace/ops-cr007 rev-parse ci/CR-007-go-1.27.4` 讀取；10:26:29 對維運目錄執行 `sha256sum -c SHA256SUMS`，73 筆全部 OK）：
- CR-007 v0.4 正文 `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.4.md` sha256 `d4f390e9574bba6cbac3dcf6de44ff254ae45f38a92890d891461e1fa47b9ec6`（539 行）
- 維運目錄 SHA256SUMS `/workspace/rebuild/cr-007/SHA256SUMS` sha256 `d4c7813a7c92e184d2f3cafc46379e79ce9a9edab9c43d4c8735d20dc37622ff`（89 列、73 筆校驗）
- patch `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4.patch` sha256 `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e`
- `ci-devsecops.proposed.yml` sha256 `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775`
- `go.mod.proposed` sha256 `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77`
- 擬議 commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`（parent `00fedc2d131b58e23961df6f410776fc39dd280f`，4 檔）
---

## 1. 範圍聲明

本書面由安全部本人出具，只對上列 **CR-007 文件 v0.4**（正文與 SUMS，以及未改的 patch／proposed.yml／go.mod.proposed／commit）作結論：**同意進入審查部複審／使用者簽核**。

本書面**不是**可合併、可推送、可開 PR、可推金絲雀分支的核准。這些行為須使用者本人核准，並綁定當時完整 SHA。任何轉述（含 t432s1679）都不得取代該核准。本書面也**不是**對尚未存在的 PR head 的合併前書面確認；該確認須在 S2 對實際 PR head 另出具，head 一變即作廢。

安全部 12 號書面（`docs/06-security/evidence/cr-007-review-v0.2/12-security-written-confirmation-CR-007-v0.2.md`，sha256 `2c8fe9993ce1694898d51030b4bc74eb6c8ed2c5d05ee6dec502c9d2413d6bf3`）綁定的是 CR v0.2 正文 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121` 與當時 SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`。該檔第 27、80 行載明正文、SUMS、patch、proposed.yml、go.mod.proposed 或 commit 任一改變即失效。本 v0.4 已改正文與 SUMS，**12 號已失效，由本件取代**。

若 CR v0.4 正文、維運目錄 SHA256SUMS、patch、`ci-devsecops.proposed.yml`、`go.mod.proposed`、或 commit `9703390518f25e162a9d2a7d17bd62d5b0bea120` **任一改變**，本書面即失效，須重新出具。

## 2. v0.2→v0.4 差異摘要與安全影響

另有 CR v0.3（`CR-007-ci-go-1.27.4-v0.3.md`，自算 sha256 `88a5e7c44dda1edad8d69a6d660f56f509759b52e7bf6537940c7dde821c27e1`，519 行；與 `…-v0.3.bak.md` 位元組相同）。v0.2→v0.3 處理審查部 CR007-R2（改引企劃 v0.2、引入設計／研發對 v0.2 的確認、以 12 號滿足 R2 (c)、更正 39 號行號、L7 引用改為「品保部.md §1 第 5 項」）。v0.3→v0.4（2026-12-01）依審查部裁示新增 §4.3 失效條款對照表，並改寫 §4.2；狀態改為待各部門出具綁 v0.4 的書面後再送複審。兩段都只改 CR **文件**與目錄清單。

**本體未變（與 v0.1／v0.2／v0.3 記載相同，本輪自算相符）：** patch `c30369b2…bbe9e`、proposed.yml `7d37e6d8…1775`、go.mod.proposed `c2041f91…8c77`、commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`。因此未重做完整 patch 範圍核對；上一輪對 GOTOOLCHAIN=local、go1.27.4 精確 pin、`check-latest: false`、無 toolchain 行、三處 setup-go 同 commit、gosec v2.30.0 與指定 h1、govulncheck v1.8.0、四項 required checks 不弱化、斷言步驟的結論沿用。

**L 判準：** L1～L6、L8 自 v0.2 至 v0.4 **逐字相同**。L1／L8 仍將三個 Go job 的 setup-go 環境輸出 `GOTOOLCHAIN='local'` 作為**判定**（基準 run 41777183872 為 `'auto'`）。L7 僅在 v0.3 把「品保 S1／§1 第 5 項」寫明為「品保部.md §1 第 5 項」（審查部 S9 建議），硬條件（0 fail、0 skip、pass＝181、`-race`、CT 14、ENG-011）未放寬。v0.4 相對 v0.3 未再改 L 判準。

**引用核對（自算相符，非必改）：** 39 號 v0.3 sha256 `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`、git blob `86b5f24c13208907c8c4626509453c306f3fc6ae`、12 號 `2c8fe999…6bf3`、11 號 `2ed94afc…42d8`、addendum `3c1d6f8c…0ac5`、原 cr-007-review-v0.2 SUMS `ca451948…72b`、README v0.39 `fdf45c2c…bab0`、39 號 v0.2 快照 `03ec986f…4f9e`，均與 CR v0.4 所引相符。12 號第 27、80 行原文與 §4.3 摘錄相符。CR v0.4 出具時 39 號現行檔仍為 v0.3、README 仍為 v0.39，引用正確；其後 39 號若依 D-25 同步改版為 v0.4、README 改 v0.40，屬後續文件同步，不回溯構成 CR v0.4 的雜湊錯誤。

**安全影響：** 未放寬門檻，未改本體，無新增技術風險。變更屬程序／綁定文件。CR 明寫不宣稱各部門已確認 v0.4，處理正確。

**必改項：無。**

## 3. §10 第 1～11 項對 v0.4 仍成立

因本體（patch／proposed.yml／go.mod.proposed／commit）未變，39 號 §10 第 1～11 項對 CR-007 **v0.4** 仍成立，結果與對 v0.2 時相同：

| # | 對 v0.4 的結論 |
|---|---|
| 1 | **仍成立（PASS）**。編號 CR-007，標準變更 |
| 2 | **仍成立（PASS）**。go.mod.proposed 雜湊未變 |
| 3 | **仍成立（PASS）**。proposed.yml 雜湊未變 |
| 4 | **仍成立（PASS）**。三個 Go job 仍設 job 層級 `GOTOOLCHAIN: local` |
| 5 | **仍成立（PASS：設計與本機模擬；待實測：CI／L8）**。斷言步驟仍在未改的 patch 內 |
| 6 | **仍成立（PASS）**。v0.4 文件亦未放寬門檻、未改 job 名或 ruleset |
| 7 | **仍成立（PASS，附說明）**。commit 仍為 4 檔，兩個 README 只改第 16 行 |
| 8 | **仍成立（PASS）**。回滾說明未改 |
| 9 | **仍成立（PASS）**。G404 計畫與「推前須使用者核准」仍在；分支尚未建立 |
| 10 | **仍成立（PASS，附建議）**。S5 時點仍待確認（03／01 可在 S3 後，等 S4 亦接受） |
| 11 | **仍成立（PASS）**。本輪對 v0.4 正文與新 SUMS 再自算，與宣稱相符；本體檔雜湊與先前相同 |

## 4. 安全部接受 L1／L8 將 GOTOOLCHAIN='local' 升為判定

**安全部接受 L1／L8 將三個 Go job 的 setup-go 環境輸出 `GOTOOLCHAIN='local'` 升為判定。** 此寫法在 v0.4 仍在（L1 第 285 行、L8 第 292 行，與 v0.2 逐字相同）。較舊「記錄」寫法嚴，與 S3／S9 相容，不需改 patch。殘餘：若 setup-go 不再列印該欄，L1 可能誤失敗，待 CI 實測，不事先改 workflow。

## 5. 待 CI 實測清單

與先前相同，本機結果不能代替：

- L1：三個 Go job 為 go1.27.4，且 setup-go 環境輸出為 `GOTOOLCHAIN='local'`
- L3：完整 log 不得出現把工具鏈切到非 1.27.4 的 `switching to go`／`downloading go1.`
- L4～L7：gosec h1、Issues／Nosec／Files／Lines（L5 基準 57／7485／0／0）、govulncheck（含 GO-2026-6859 消失）、unit-test（L7 須用 **CI artifact**；181 僅為品保本機暫定基準）
- L8：斷言步驟成功，且 setup-go 環境輸出為 `GOTOOLCHAIN='local'`
- 四項 required checks 全綠

通過後安全部再出具綁定該 PR head 的書面確認；head 一變即作廢。

## 6. 效力

本書面只綁定檔頭所列 CR v0.4 正文、維運目錄 SHA256SUMS、patch、proposed.yml、go.mod.proposed 與 commit。任一改變即失效，須重新出具。推送、開 PR、合併、推金絲雀分支仍須使用者本人核准；轉述不得取代。12 號不再作為對現行 CR 正文的有效書面。

出具當時 39 號現行檔仍為 v0.3（sha256 `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`），綁的是 CR v0.2；該檔將依 D-25 另行同步改版以改綁本 v0.4 並加入失效條款。本書面不待該改版即對 CR v0.4 生效。

## 7. 引用檔案路徑與自算 sha256

下列為安全部於 2026-12-01 10:26:29～10:27:54（Asia/Taipei，UTC+8，取自 `date`）自行重算，不是照抄。commit 以 `git -C /workspace/ops-cr007 rev-parse` 讀取。

| 路徑 | 自算 sha256 |
|---|---|
| `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.4.md` | `d4f390e9574bba6cbac3dcf6de44ff254ae45f38a92890d891461e1fa47b9ec6` |
| `/workspace/rebuild/cr-007/SHA256SUMS` | `d4c7813a7c92e184d2f3cafc46379e79ce9a9edab9c43d4c8735d20dc37622ff` |
| `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4.patch` | `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e` |
| `/workspace/rebuild/cr-007/ci-devsecops.proposed.yml` | `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775` |
| `/workspace/rebuild/cr-007/go.mod.proposed` | `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77` |
| commit `ci/CR-007-go-1.27.4`（`/workspace/ops-cr007`） | `9703390518f25e162a9d2a7d17bd62d5b0bea120`（parent `00fedc2d131b58e23961df6f410776fc39dd280f`） |
| `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.2.md` | `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121` |
| `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.3.md` | `88a5e7c44dda1edad8d69a6d660f56f509759b52e7bf6537940c7dde821c27e1` |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/12-security-written-confirmation-CR-007-v0.2.md` | `2c8fe9993ce1694898d51030b4bc74eb6c8ed2c5d05ee6dec502c9d2413d6bf3` |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/11-security-review-CR-007-v0.2.md` | `2ed94afce1bb7dcc4bf137147a89596555a7f8e2bf97ab38ed2990e8c03e42d8` |
| `/workspace/projects/short-url/docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`（出具當時現行 v0.3） | `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a` |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/SHA256SUMS` | `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b` |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/SHA256SUMS.addendum` | `3c1d6f8c6134fce47585578882e0bd53db420ee9ea66c3b1fd8805e9db0a0ac5` |
| `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review/SHA256SUMS` | `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5` |
| `/workspace/projects/short-url/docs/06-security/evidence/go-2026-6859/SHA256SUMS` | `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f` |

本檔自身 sha256 見同目錄 `SHA256SUMS`（不寫入本檔，以免循環）。
