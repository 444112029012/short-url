# 審查紀錄：CR-007 v0.1（CI 升 Go 1.27.4，修 GO-2026-6859，併 SCR-053）

- 審查部｜2026-11-19（UTC+8）｜結論：**退回＋必改清單**
- 性質：CR **文件**審查。即使日後通過，也只代表可進入使用者簽核，**不是**可合併、可推送或可開 PR。
- 依據 skill：change-management、skill-1791334090098（審查部 §七；維運 §五）、stage-gate-checklist（前置條件、退回格式）
- 提交目錄：`/workspace/rebuild/cr-007/`（本機，未入庫、未推送）
- 擬議 commit：`9703390518f25e162a9d2a7d17bd62d5b0bea120`（工作樹 `/workspace/ops-cr007`，parent `00fedc2d`，未推送）
- 前置結論：安全部 39 號 v0.1 已有「同意開 CR-007（附條件）」的草稿，但**尚未依 39 號 §10 核對本 CR 正文**（39 號第 18 行、CR §9.5 第 1 項自承）；品保／企劃／設計／研發的影響分析均未出具（§4 六列皆「待填」）

## 0. 綁定與現況（2026-11-19 審查當下）

| 項目 | 審查部查證 |
|---|---|
| `git ls-remote origin refs/heads/main` | `00fedc2d131b58e23961df6f410776fc39dd280f`（與 CR 基準相同，**尚未過時**） |
| PR #37 | 仍為 **OPEN**、未合併。head 已從初審時的 `2921d698` 變成 `80bac18a9ce721cc6303194bbbd0e7a3b90adebe`（第二個 commit：補 QUERY 與空主體斷言）。diff 仍只新增 `internal/httpapi/method_not_allowed_test.go`（+69）。base 仍是 `00fedc2d`。與本 CR 擬議檔**無檔案衝突**。CR §9.1.1 記載與現況相符。 |
| main 最近綠燈 | CR 所載 run 41777183872（2026-11-04 13:08:38 UTC+8）早於 GO-2026-6859 公告，**不能**代表今日再跑仍綠。此點 CR §0 已寫明，正確。 |

## 1. 雜湊核對（審查部自行計算；sha256 與 git blob 分開）

SHA256SUMS 自身 sha256：`a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`（與宣稱相符）。列數 **44**。`sha256sum -c` **44/44 OK**。目錄內 44 個檔案（不含 SUMS 自身）全部列入，沒有缺列、沒有多餘列。

| 檔案 | 宣稱 sha256 | 自算 sha256 | git hash-object（blob，與 sha256 **不同**） |
|---|---|---|---|
| CR-007-ci-go-1.27.4-v0.1.md | 2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de | **相符** | 43af104f04e8ec949fc87460d6e0d2ccd6dd9ae1（與宣稱相符） |
| CR-007-ci-go-1.27.4.patch | c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e | **相符** | 05637e882824f7ffd9b9377a993e545552bfa168 |
| ci-devsecops.proposed.yml | 7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775 | **相符** | 686510e37ac1c922689b4e8e7f0e72a2d049f940（與 CR §1.5 相符） |
| 01-ci-pipeline-v0.2.6.md | e48cd1aca998a2db2dea812b2459bebf831ce7c3176ec96fe2eff85afb0ccba4 | **相符** | 7586252cd6db5a744a7e1a082f0275cddb98d8e7 |
| 39 號複本 | 94fd2f88f98667d1cf725431172f8baf12cd36eea83da84e1613fb603f18d579 | **相符** | 40542325aa0641e27bd767b06d6e00c6c31a8420（與 CR 開頭相符） |

CR §8 引用的 origin/main 檔案，審查部自算結果全部相符：35 號 `1000dd9f…f38e`、13 號 `5f157eb2…92ac`、03 號 `8e953005…4640`、01-ci-pipeline v0.2.5 `e57461c6…cba4`、21 號 `45c33ef6…3060`；現行 go.mod `3a33db76…fe25`／blob `9fea0268…904a`、workflow `06833a31…f245`／blob `af4c3942…a47f`、README.md `e374f10e…8e87`、README.en.md `8fa33a86…2ded`、go.sum `3965f876…8b20`。

安全部證據 `/workspace/projects/short-url/docs/06-security/evidence/go-2026-6859/SHA256SUMS` 自算 `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f`，66 列，`-c` 全部 OK（目錄不在 origin/main，與 CR 記載相符）。

**沒有雜湊不符。** sha256 與 blob 全程分開書寫，CR-006 的這項教訓有套用。

## 2. patch 套用（暫存 worktree，用完已刪）

- 基準：`git worktree` 於 `00fedc2d`。`git apply --check` **exit 0**；實際套用成功。
- 變更檔只有 4 個：`.github/workflows/ci-devsecops.yml`、`README.md`、`README.en.md`、`go.mod`（31 insertions、7 deletions）。與 `97033905` 的 tree **逐位元組相同**。go.sum 不變。凍結檔（35 號 1000dd9f、34 號 ed210033、CR-006 v0.4 818f48eb、36 號 v0.1.1 快照 2936baec）**未改**。
- 套用後雜湊：go.mod `c2041f91…8c77`、proposed.yml `7d37e6d8…1775`、README.md `0ee50f61…d0a9`、README.en.md `e66f2b20…4e38`，與 CR §1.2／§1.3 及 `file-hashes.txt` 相符。
- 與 §1.1 範圍清單逐行核對（行號以套用後 proposed.yml 為準）：第 6 行註解改 1.27.4／CR-007／GO-2026-6859；`secrets-gitleaks` 不加 env、不加斷言；三個 Go job 的 job 層級 `env:`／`GOTOOLCHAIN: local` 在第 58–59、95–96、146–147 行；三處 `go-version` 在第 64、101、152 行（皆 `"1.27.4"`）；斷言步驟在第 66–71、103–108、155–160 行，皆位於 setup-go 之後、下一既有步驟之前；`check-latest: false`、setup-go SHA `40f1582b…baff`、gosec／govulncheck／h1／job 名／cache 皆不變。go.mod 只有第 3 行 `go 1.27.4`，**沒有** toolchain 行。README 兩檔第 16 行釘版句改 1.27.4，「Go 1.27.x」系列描述維持不變。
- Grok 原清單之外多出的 job 層級 env 與斷言步驟，§1.4 有明列，內容與實際 diff 相符。

## 3. 四層檢查

### ① 完整性（未達，見 R1）

change-management 的 CR 格式要求各角色填寫影響分析；「影響分析遺漏的文件，在審查時發現即退回補齊」。skill-1791334090098 §七.B：前置專業結論未到位，直接退回。本 CR 自訂 §9.4 也把審查放在「① 各部門影響分析 → ② 安全部依 39 號 §10 核對本草稿」之後。

現況：§4 表六列皆「待填」；§9.5 第 1、2 項自承待確認；39 號第 18 行寫明效力不及於尚未依 §10 核對的正文。先例：CR-006 審查通過時（`/workspace/review-CR-006-2026-10-28.md`）影響分析與安全／品保書面結論都已附上。

因此本草稿**尚不能進入使用者簽核**。技術內容仍完整核過，見下列各節與 S 項。

### ② 一致性

- 擬議 commit、patch、proposed.yml、go.mod.proposed、兩個 README 互相一致（§2）。
- §9.1 對 S1～S9 的「條件」欄，與 39 號 §8 第 151～159 行**逐字相符**（審查部對過原文）。
- SCR-053 出處：35 號 §3 第 5 項（第 31 行）引文與 origin/main 原文相符；第 28 行「這次不加斷言」的敘述正確；39 號改為併入本次，CR 有寫衝突判斷。
- 已知張力：39 號 S5（第 155 行）把根目錄 README 釘版句排在「S4 之後」，與維運把 README 放進本體同一 commit（§1.3、§9.5 第 3 項）不一致。維運已標「待確認」，並引用 39 號第 161 行「同一 PR 可附帶與本 CR 直接對應、且不放寬門檻的說明文字」，以及 CR-006 把 README 留到後續曾被 PR33-R1 退回的教訓。這不是隱瞞，列 S1，不另開必改。
- 39 號 §7 的使用者決定標為 Grok Bot **轉述** t432s1679；CR 沒有把它當成推送核准。§9.4 ⑤／⑬ 仍要求使用者本人在維運部聊天核准並綁 SHA。這一點一致、正確。

### ③ 可追溯性

- 需求：SEC-009／SEC-010、NFR-004、SI-05、SCR-053、13 號 C8（origin/main 第 115 行，自算核對）。
- 標準變更分類：見 §5。
- L1～L8 判準可對到 job／步驟；L6 明確只看 sca-govulncheck 的「Run govulncheck」，不用 dependency-review 代替，且不加 `^` 錨點（QA-M10）。
- 矩陣／測試案例的更新屬品保影響分析，目前空白（併入 R1）。

### ④ 目標達成

本草稿要達成的是：「一份可送簽核的 CR，範圍正確、教訓有套用、漏洞依據可查、回滾與金絲雀可執行、授權閘門符合原則」。

- 範圍、patch、教訓 L6／blob 分寫／單一 commit 允許後續 D-10 merge：已達成。
- 漏洞事實：官方來源可查，見 §6。
- 斷言設計合理，但 **CI 尚未實跑**（誠實標示，見 S2）。
- **尚未達成**「可進入使用者簽核」：缺影響分析與安全部對本草稿的 §10 核對（R1）。

## 4. CR-006 教訓 L1～L7 是否套用

對照 CR-006 v0.4、`/workspace/review-CR-006-2026-10-28.md`、`/workspace/review-PR31-2026-11-02.md`（含 t358s1351）、D-21：

| 教訓 | 套用情況 |
|---|---|
| L1／L3 合併判讀（GOROOT／`go version` 加「不得 switching to go」） | §5.1 L1、L3 及文末「必須合併判讀」有寫，並新增 L8 作為 CI 步驟，且註明不能取代 L1＋L3。已套用。 |
| L2 快取只記錄、不改 cache 設定 | §6 R1。已套用。 |
| L4 gosec h1 比對不變；h1 不證明建置用 Go 版本 | §5.1 L4。已套用。 |
| L5 Issues 0／Nosec 0；Files／Lines 須與 merge-base 基準相同 | §5.1 L5 有寫；基準數字**尚未**自 main run 重取（§9.5 第 7 項已標待取證）。方向正確，執行時點見 S3。 |
| **L6 只看 sca-govulncheck「Run govulncheck」，不是 dependency-review**；`grep -c 'No vulnerabilities found\.'`＝1；`This scan also found` 不加 `^`；不得為過關而放寬 | §5.1 L6 第 195 行完整寫入。**已套用。** |
| L7 unit-test 指令含 `-race`；pass 數＝merge-base 基準 | §5.1 L7 有寫；基準同樣待重取（S3）。本機 V6 的 181 已標「僅供參考、不得代替」。 |
| **sha256 與 git blob 分開寫、不可混用** | 開頭、§0、§1、§8 皆分開。**已套用。** |
| **單一 commit 判準允許後續因 D-10 而以一般 merge 同步，不把 merge commit 算成夾帶** | 39 號 S1 原文與 CR §9.1 S1「怎麼滿足」都寫了；並引用 QA-S12／D-21 先例。同步方式明定一般 merge，不 rebase、不改寫、不 force push。**已套用。** |

維運部特別請審的三點（L6、blob／sha256、單一 commit／D-10 merge）均成立。

## 5. 「標準變更」分類

- change-management 定義：低風險、已有既定程序、可重複；例子包含「依 Dependabot 更新修補版」。核准者是「當責角色（**預先核准的清單內項目**）」。repo 裡**仍然沒有**這份預先核准清單（PR #36 審查已指出）。
- 專案依據：13 號 C8（第 115 行）明文「Go 後續修補版（1.27.3…）同樣以精確釘版＋CR（**標準變更**）更新」；39 號 §1、§6.1 亦定為標準變更、不是緊急變更（風險低、非已在利用的事故）。這不是更換技術選型（D-04 仍是 Go），不落入核准矩陣的「技術選型定案 → 使用者拍板」那一格。
- CR-006 先例：同樣依 C8 列為標準變更，但**比照完整流程**（各部影響分析、審查、**使用者簽核**）。核准紀錄為 t358s1351（2026-10-28 16:30，widget 題目綁定 CR v0.4 sha256 `818f48eb`、patch `c3939e62`、35 號 `1000dd9f`，回覆「核准 CR-006」），見 `/workspace/review-PR31-2026-11-02.md` 第 49 行。
- 本 CR §9.4 ④ 仍安排使用者拍板，⑤／⑬ 另要求推送與金絲雀由使用者在維運部聊天親口核准並綁 SHA。這比「僅當責角色核准」更嚴，與 CR-006 一致，**可以接受**。
- 建議（S6）：結案後把「Go 修補版精確釘版升級」寫進預先核准清單；建立該清單本身是流程變更，仍要使用者拍板。

## 6. GO-2026-6859 與 Go 1.27.4 的事實依據

審查部以 WebFetch／WebSearch 查官方來源（不臆測）：

- https://pkg.go.dev/vuln/GO-2026-6859 與 https://vuln.go.dev/ID/GO-2026-6859.json：ID GO-2026-6859，別名 CVE-2026-97054，`published` 2026-11-11T02:51:11Z（＝11/11 10:51:11 UTC+8），影響 `before go1.26.11` 以及 `from go1.27.0-0 before go1.27.4`，修正版含 **go1.27.4**。官方 JSON **沒有** CVSS。摘要為 HTTP/1 伺服器在 MaxBytesReader 超限時未同步寫入 `Connection: close`，可能 panic。與 CR §2、39 號 §3 **相符**。
- https://go.dev/doc/devel/release#go1.27.4：go1.27.4 released **2026-11-10**，含 cgo、`go` 命令、compiler、linker 與 **`net/http`** 的安全修正。存在、可查。
- golang-announce（搜尋結果）：`[security] Go 1.27.4 and Go 1.26.11 are released`，本條為 CVE-2026-97054。與 39 號記載相符。
- 次要來源（NVD／GHSA Medium 5.9）審查部本次**沒有**另行向 NVD 重抓；CR／39 號已標明「不得寫成官方評等」，與官方條目不矛盾。
- 發行檔 sha256 `7226736c…b840`：安全部證據 `10-go1.27.4-tarball-sha256.txt` 寫明與 `go.dev/dl/?mode=json` 相符，SUMS 已核。審查部未再下載 tarball。
- 14 日阻擋規則不適用（非 High／Critical）：與 03 號 §4／§5 相符。Medium 追蹤期限 39 號寫「若採次要來源，自 2026-11-11 起算最遲 2026-12-11」。今天是 2026-11-19，仍在期限內。

## 7. SCR-053 與 39 號 S1～S9

- 定義與建議內容：35 號第 31 行原文已核對，CR §1.7 引文正確。最遲 2026-11-30 決定是否提出；本次依 39 號（及轉述的使用者決定第 3 項）併入，沒有只改註解。
- S1～S9：CR §9.1 條件欄逐字引用 39 號第 151～159 行，落實說明與擬議 diff 相符（含「待 PR 實測」、README 時點待確認、金絲雀須使用者核准、#37 用一般 merge、舊 run 44481880764 不得用於合併）。
- 39 號與證據目錄不在 origin/main：CR 已揭露（S4）。

## 8. 斷言步驟與 `GOTOOLCHAIN: local`

- 環境：本機無 actionlint，改用 PyYAML 解析 proposed.yml，語法正確。四個 job 名稱不變；`secrets-gitleaks` 的 job env 為空；三個 Go job 皆為 `GOTOOLCHAIN: local`。斷言步驟都在 setup-go 之後，且無 `continue-on-error`。
- 失敗條件：`go env GOVERSION` 不等於 `go1.27.4` 就印 `::error::` 並 `exit 1`，會讓該 required job 失敗。
- 本機模擬（只測腳本邏輯，不是 CI）：`GOTOOLCHAIN=local` 下，Go 1.27.4 得到 `go env GOVERSION=go1.27.4`（會通過）；Go 1.27.3（`/workspace/tools/go1.27.3`）得到 `go1.27.3`（會失敗）。行為符合設計，沒有誤擋 1.27.4、也不會放过 1.27.3。
- **尚待 PR 實測的風險**（CR §6 R8、L8 已標）：job 層級 env 在 **setup-go 執行時就已存在**。setup-go 通常自行下載官方發行檔，理論上不依賴 GOTOOLCHAIN；但若 action 內部有呼叫 `go`，`local` 是否妨礙安裝 1.27.4，必須用 PR CI log 證明（對應 L1／L3／L8）。在使用者核准推送之前，不能也不應宣稱這一步已在 CI 驗證。此項不構成退回理由（無法在未推送下記實跑），列 S2。

## 9. 回滾、金絲雀、與 PR #37 的順序、授權

- **回滾**（§7）：做法是對本體 commit 做 `git revert`（或對 merge 再 revert），同一個 commit 把 workflow、go.mod、兩個 README 還原到已寫明的 sha256，並且 **GOTOOLCHAIN 與斷言一併回滾**（39 號 S7）。回滾 PR 要四綠，推送須使用者核准。禁止改 `1.27.x`／`stable`、放寬門檻等。可執行。回滾值與本次自算的 main 原文雜湊相符。
- **G404 金絲雀**：依據存在——32 號（CR-005 K4 結案）與 CR-006 S4：合併後 7 日內，用 `workflow_dispatch` 或不合併分支，樣本應讓 `sast-gosec` 出現 G404 HIGH、Issues 1、exit 1，取證後刪分支；推分支前須使用者核准。本 CR 分支名 `canary/cr007-g404-red`，§9.4 ⑬ 把刪除操作時間與 `ls-remote` 確認不存在的時間分開記載，有吸收 CR-006 的教訓。可執行。樣本路徑只寫「沿用既有金絲雀」，建議在執行時寫明具體路徑（S7）。
- **與 PR #37**：無檔案衝突。S8 要求 #37 等本 CR 進 main 後再以一般 merge 同步、重取四綠，舊 run 不得用於合併。與 D-10、D-21 先例一致，不衝突。目前 `sca-govulncheck` 已紅，39 號不建議在紅燈下合併 #37，CR 記載正確。
- **授權**：⑤ 之前不推送、不開 PR、不改 GitHub 設定；任何推送／開 PR／改描述／推金絲雀分支，都要使用者本人在**維運部聊天**以自己的話核准並綁當時完整 SHA；代理人轉述不算。符合團隊原則（資安條件由安全部訂、使用者最終拍板、推送要本人核准）。39 號 §7 的 t432s1679 僅為轉述，審查部本次**未**獨立核對該 widget 原文（S5）。

## 必改清單

CR007-R1｜完整性／變更管理流程（change-management「影響分析由各角色填寫；遺漏者審查時退回補齊」；skill-1791334090098 §七.B 前置專業結論；本 CR 自訂 §9.4 ①→②→③）｜§4 影響分析表六列皆「待填」；安全部 39 號尚未依 §10 核對**本 v0.1 正文與 SHA256SUMS**（39 號第 18 行、CR §9.5 第 1 項）；品保／企劃／設計／研發沒有綁定本檔 sha256 `2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de` 的書面評估。依先例，CR-006 是在影響分析與安全／品保結論齊備後才通過，進入使用者簽核｜請各角色完成影響分析（可寫「無影響＋理由」）；安全部依 39 號 §10 11 項檢查清單核對本草稿（含 SHA256SUMS 與擬議檔雜湊），出具綁定本檔 sha256 的書面結果，並對 README 同一 commit 是否接受 S5 時點（見 S1）表示意見；品保補測試／追溯／L7 驗收條件。完成後送複審，複審只看本項與受影響段落｜企劃部、設計部、研發部、安全部、品保部（§10 核對由安全部）

## 非阻擋建議（S）

- S1：README.md／README.en.md 釘版句納入本體同一 commit，與 39 號 S5「S4 之後一併改」的時點並不完全相同。維運已在 §1.3、§9.5 第 3 項標待確認。審查部傾向接受同一 commit（釘版句屬於 39 號第 161 行允許的「與本 CR 直接對應、不放寬門檻的說明文字」；也可避免 CR-006 把 README 留到後續而被 PR33-R1 退回的情況）。請安全部在 §10 核對時書面接受或要求拆出，不要再含糊。
- S2：斷言步驟尚未在 CI 實跑（L8／§6 R8）。YAML 語法正確，步驟位置與失敗條件合理，本機正／反模擬符合設計。殘餘風險是 job 層級 `GOTOOLCHAIN: local` 在 setup-go 執行時就已存在，是否影響 action 安裝 1.27.4，必須看 PR CI 的 L1／L3／L8。在使用者核准推送並跑完 CI 之前，不得宣稱已驗證。
- S3：L5 的 Files／Lines、L7 的 CI pass 數，尚未從 main 的 ci-devsecops run 重取（§9.5 第 7 項已標待取證）。推送前須自**當時** main run 重取，不得用本機 181 代替。目前 main 仍是 `00fedc2d`，可先自 run 41777183872 取基準；若推送前 main 前進，必須再取一次。
- S4：39 號、`docs/06-security/evidence/go-2026-6859/`、本 CR 目錄目前都只在本機，尚未入 origin/main。入庫時程維持由總協調／安全部安排，不阻擋簽核，但簽核呈報應寫明「審查對照的是本機雜湊」。
- S5：39 號 §7 所載使用者決定（t432s1679，16:01）標為 Grok Bot 轉述，安全部未取得原話；審查部本次也未獨立核對該 widget 原文。不得把轉述當成推送、開 PR 或金絲雀的核准。實際授權仍以使用者在維運部聊天、綁定當時完整 SHA 的原話為準（§9.4 ⑤／⑬ 已寫明）。
- S6：標準變更的專案依據充分（13 號 C8、39 號、CR-006／t358s1351），且本 CR 仍安排使用者拍板。change-management 所稱「預先核准清單」仍不存在。建議本 CR 結案後把「Go 修補版精確釘版升級」寫進該清單；建立清單本身是流程變更，要使用者拍板。
- S7：G404 計畫可執行、依據充分（32 號、CR-006 S4）。建議在執行計畫寫明樣本的具體路徑（例如 `docs/09-cicd-env/evidence/cr-005/11` 或 CR-006 金絲雀樣本），以免執行時口徑不一。PR #37 現況（head `80bac18a`、只改測試檔、sca 紅燈）與本 CR 記載相符，無檔案衝突；同步須用一般 merge，並重取四綠。

## 與維運部宣稱不符之處

沒有實質不符。下列均已核實：

- 基準 `00fedc2d` **仍是** origin/main 現值，patch 可套用，SUMS 與範圍清單一致。
- SHA256SUMS `a31ada44…20e6`、44 列、`-c` 全 OK，涵蓋目錄內全部檔案。
- CR／patch／proposed.yml／01-ci-pipeline-v0.2.6.md 的 sha256，以及 CR 的 git blob `43af104f…`，全部相符；sha256 與 blob 沒有混用。
- 本機單一 commit `97033905`、未推送；範圍與「多於 Grok 原清單的行已在 §1.4 明列」相符。
- 斷言「待 PR 實測」、L5／L7 數字待自 main run 重取、回滾為 `git revert` 後重跑四項 check、合併後做 G404、#37 之後用一般 merge 同步、推送與金絲雀須使用者在維運部聊天核准並綁 SHA：均已寫入 CR，且與查證相符。

唯一要對外部讀者澄清的是：**PR #37 尚未合併**，head 已更新為 `80bac18a`（不是初審的 `2921d698`），這一點 CR §9.1.1 已經寫對，不是維運漏改。

結論：退回。完成 R1 後送複審；複審只看必改項與受影響段落。本次沒有留言、沒有推送、沒有改專案檔。
