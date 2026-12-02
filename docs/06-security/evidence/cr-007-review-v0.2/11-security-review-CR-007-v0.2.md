# 安全部對維運 CR-007 v0.2 複核意見

- 部門：安全部
- 對象：維運部交付 `CR-007-ci-go-1.27.4-v0.2.md`
- 時區：Asia/Taipei（UTC+8）；下列時間皆取自 `date`（box 顯示 CST）
- 複核時段：2026-11-19 16:51:38～本報告打包時
- 約束：全程只讀。未修改 `/workspace/rebuild/cr-007/`、`/workspace/ops-cr007` 或其他部門檔案。GitHub 只讀（未推送、未留言、未開 PR、未建立或推送分支）。未撰寫 exploit。證據只新增於本目錄。
- 對照意見：39 號現行檔為 v0.2（D-25 檔名仍為 `39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`），sha256 `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e`。
- 查證與推論／建議在各點分開標示。

---

## 0. 交付雜湊與本體檔是否與 v0.1 相同

### 查證

| 項目 | 期望 | 實測（2026-11-19 16:55:43 CST） | 結果 |
|---|---|---|---|
| CR v0.2 | `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121` | 相同；461 行 | PASS |
| 維運目錄 SHA256SUMS（已更新） | 若有更新則 `sha256sum -c` 並記錄新值 | 檔 sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`；74 列、64 筆校驗列全部 OK，失敗 0 | PASS |
| 39 號 v0.2 | `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e` | 現行檔相同 | PASS |
| CR v0.1（差異對照用） | `2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de` | rebuild 目錄內 v0.1 檔相同（無需改用上一輪複本） | PASS |
| patch | `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e` | 未變 | 相同 |
| `ci-devsecops.proposed.yml` | `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775` | 未變 | 相同 |
| `go.mod.proposed` | `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77` | 未變 | 相同 |
| 擬議 commit | `9703390518f25e162a9d2a7d17bd62d5b0bea120`（父 `00fedc2d…`） | `/workspace/ops-cr007` 分支 `ci/CR-007-go-1.27.4` 仍為此 commit；4 檔（workflow、go.mod、兩份根 README 第 16 行）；ahead 1 of origin/main | 相同 |

因 patch／proposed／go.mod.proposed／commit 均未更換，**未重做**上一輪完整 patch 範圍核對。上一輪結論仍適用：只改 go.mod、`ci-devsecops.yml`、兩份根 README 第 16 行；其餘不變。

獨立產生的 v0.1↔v0.2 unified diff 見 `03-cr-v0.1-vs-v0.2.diff`（355 行）。與維運提供的 diff 檔若雜湊不同，屬 diff 標頭路徑／時間戳差異，不影響本文內容比對。

---

## 1. L1／L8 把 `GOTOOLCHAIN='local'` 升為判定，與 39 號 v0.2 §11「記錄」是否一致

### 查證

- CR v0.2 §5.1 **L1**（第 229 行）將三個 Go job 的 setup-go 步驟環境輸出「**必須**是 `GOTOOLCHAIN='local'`」寫成**判定**：基準 run 41777183872 為 `'auto'`；任一 job 仍為 `'auto'` 或不為 `'local'` 即不通過。對齊 L8、品保 QA-CR007-16(b)、品保 M2。
- **L8**（第 236 行）在既有斷言步驟（步驟名稱「Assert Go toolchain is go1.27.4 (SCR-053)」、log 須有 `go env GOVERSION=go1.27.4`、步驟 success）之外，另要求同一 setup-go 環境輸出必須是 `GOTOOLCHAIN='local'`（與 L1 對齊）。L8 仍標「待 PR 實測」。
- 39 號 v0.2 §11 第 230 行對 L1 仍寫：「L1（三個 Go job 為 go1.27.4，並**記錄** `GOTOOLCHAIN`）」。
- 39 號 S3（第 154 行）：要求 `GOTOOLCHAIN=local` **生效**。S9（第 160 行）：結案前須在 S2、S3 證實（含 L8／L1／L3）。
- 取值方式（查證 CR 原文與基準 log，非臆測新步驟）：判定來源是 **setup-go 步驟已有的環境輸出**（基準 log 三個 Go job 皆出現 `GOTOOLCHAIN='auto'`、`GOVERSION='go1.27.3'`）。**不是**要求在斷言步驟加印 `go env GOTOOLCHAIN`，也**不是**要求新增 workflow 步驟。既有 patch 已在三個 Go job 設 job 層級 `env: GOTOOLCHAIN: local`。因此 L1／L8 這項加嚴**沒有超出 S1 範圍，也沒有超出已核可的 patch `c30369b2…`**。

### 判斷（推論／建議）

- 兩邊用詞不一致：39 號寫「記錄」，CR 寫「判定」。
- **不是互相否定的矛盾，不構成退回或必改。** S3／S9 本就要求 GOTOOLCHAIN=local **生效**；把 setup-go 環境輸出的 `'local'` 當成通過條件，是把「生效」寫成可檢查的判定，**CR 較嚴，可以接受**。
- **建議 39 號出 v0.3**，將 §11（及若仍寫「記錄」的待實測列表）改為：L1／L8 判定三個 Go job 的 setup-go 環境輸出為 `GOTOOLCHAIN='local'`。這是文件同步，**不是**同意 v0.2 或進入 PR 階段的前提。
- 殘餘（待 CI 實測，非本輪必改）：若未來 setup-go 不再以相同格式列印 `GOTOOLCHAIN=…`，L1 判定可能在環境其實正確時失敗。目前基準 log 證實該格式存在。不建議為此先改 patch。

---

## 2. §9.5 第 8 項是否忠實呈現 39 號 v0.2 對 03／01 時點的建議；安全部立場

### 查證

- CR v0.2 §9.5 第 8 項（第 452 行）原文要點： 「39 號 v0.2 S5 建議：03 號 §2 與 01-ci-pipeline §2.1 在 S3 之後即可改，不必等 S4（等 S4 亦接受）」；狀態 **待確認**（需企劃部知悉、審查部表示；維運尚未把 ⑭ 改成已定案的新時點）。
- §9.4 ⑭（第 435 行）同樣標為 39 號 v0.2 S5 **建議**，本 v0.2 將此時點列為待確認，**尚未定案**。
- 對照 39 號 v0.2 S5（第 156 行）：明確標為「安全部建議，非政策改寫」；README 釘版句可隨本體 commit；03／01 在 **S3** 之後即可改，不必等 S4；若審查部／維運傾向仍等 S4，亦接受。
- CR §9.1 對 S5 的轉述是**精簡而非逐字**（刪了行號註與部分括註），但建議要旨、「非政策改寫」、S3 後可改、等 S4 亦接受，均保留。不構成政策改寫。

### 安全部立場（建議，與 39 號 v0.2 相同，未改）

- 03 號 §2 與 01-ci-pipeline §2.1 **可在 S3 之後改**；**等 S4 亦接受**。
- 維運把該項維持「待確認」、未自行改寫為已定案時點，處理正確。安全部無需在本輪要求改 CR 正文。

---

## 3. G404 樣本、本機 gosec、分支命名與 S4

### 查證

- 樣本存在於維運目錄：`/workspace/rebuild/cr-007/evidence-canary-g404-sample/internal/cr007canary/canary.go`。
- sha256 `85a5477ceda79813088f1470727f4d1ff2fce241bc145a689892f8d4779126a4`，與 CR §9.4 ⑬（第 434 行）全文相符。
- 第 12 行確為 `b[i] = alphabet[rand.Intn(len(alphabet))]`；套件名 `cr007canary`。`/workspace/ops-cr007` 內無此路徑；該樣本**不在** commit `97033905` 內（符合「合併後再做金絲雀」）。
- 分支 `canary/cr007-g404-red`：2026-11-19 16:52:51 CST，`git ls-remote --heads https://github.com/444112029012/short-url.git 'canary/*'` 出口 0、無任何 ref。尚未建立、尚未推送。
- §9.4 ⑬ 寫明：**推分支前**須使用者本人在維運部聊天核准並綁定當時完整 SHA（轉述不算）。符合 S4。
- gosec：使用既有 `/tmp/cr007-clean-gopath/gopath/bin/gosec`（v2.30.0，h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`，2026-11-19 16:53:14 CST 驗過）。未使用 `~/go/bin/gosec`（實為 v2.21.4，已排除）。無需重新 `go install`。
- 獨立 worktree（16:53:24–16:53:39 CST）：自 `00fedc2d` 建立 `/workspace/sec-go1274/cr007-canary-gosec`，套用既有 patch，只複製樣本，執行 `gosec -fmt=text -no-fail=false -severity=high -tests ./...`。
  - **exit 1**
  - 唯一發現：`canary.go:12` **G404**（CWE-338），Severity **HIGH**，Confidence MEDIUM
  - Summary：Issues **1**，Nosec 0，Files 58，Lines 7500（相對 L5 基準 57／7485，多出的 1 檔／15 行即樣本本身）
  - 全樹無其他 HIGH 發現
- 跑完已刪 worktree 內樣本，並 `git worktree remove --force` 整個測試 worktree；16:55:50 CST 再確認該目錄不存在。未建立或推送分支。

### 判斷

- 金絲雀路徑、雜湊、第 12 行、預期紅燈（G404 HIGH、Issues 1、exit 1）本機已證實。
- 分支命名與「推前須使用者在維運部聊天核准並綁定 SHA」符合 S4。本輪**不得、亦未**建立或推送該分支。t432s1679 仍為轉述，不能當作推分支核准。

---

## 4. L5／L7 基準（run 41777183872）與是否影響同意進 PR

### 查證

- 安全部未登入 API 仍無法取得 Actions log：2026-11-19 16:55:17–16:55:20 CST，對 job 126400144942 與 run 41777183872 的 logs 端點皆 **HTTP 403**（`Must have admin rights to Repository.`）。見 `10-unauth-job-log-403.txt`。
- 改核對維運目錄內 log 副本（只讀）：`02-run-41777183872.log` sha256 `4f67d36a838a30cf11bf58ae40843f67ae8f60a9ded22f9107d1dd4c5cb97016`。獨立擷取（16:52:49 CST）與 CR 引用一致：
  - sast-gosec「Run gosec」摘要（log 約第 1063–1066 行）：**Files : 57**、**Lines : 7485**、**Nosec : 0**、**Issues : 0**。此即維運所寫 57／7485／0／0。欄位定義與 CR §5.1 L5 及 gosec 標準 Summary 一致：Files／Lines／Nosec／Issues。L5 硬條件仍是 **Issues 0、Nosec 0、exit 0**；Files／Lines 須與 merge-base 基準相同。
  - 三個 Go job（unit-test、sca-govulncheck、sast-gosec）各出現一次：`Setup go version spec 1.27.3`、`go version go1.27.3 linux/amd64`、`GOTOOLCHAIN='auto'`、`GOVERSION='go1.27.3'`。
- artifacts JSON sha256 `244563f989470892c537c9a4622920af0d228ee4528f7d00c64a06d6cd95856c`，內容 `{"total_count":0,"artifacts":[]}`，與「L7 CI artifact 已過期」相符。
- L7 基準 181 pass／0 fail／0 skip（指紋 `fbf1bb17…8b59`，CT 14，ENG-011 PASS）CR 已標為**品保本機重跑**，並寫明 PR 與合併後兩個 run 仍須下載 CI artifact，不得用本機數代替當次 CI。本輪安全部**未**把 181 當作已由 CI artifact 證實的數字。
- L2 快取雜湊：獨立以 `sha256(sha256(go.sum of 00fedc2d))` 算得 `fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`（16:54:14 CST），與 v0.2 更正值及該 run log 相符。v0.1 的 `cf6b0d42…a025` 確非現行 go.sum。L2 仍「只記錄，不作判定」。

### 判斷（推論／建議）

- L5 基準取得方式合理：有可核對的 log 副本，數字與欄位吻合。
- L7 以品保本機數暫代過期 artifact，已標例外，且要求後續仍用 CI artifact，**可接受作為進 PR 前的暫定基準**；**不因此不同意進入 PR 階段**。PR／合併 run 必須改用當次 CI artifact；若 main 前進須重取（CR 已寫）。
- 安全部自身仍無法直接自 GitHub 取 log（403），本點 L5 的信賴建立在維運副本雜湊與內容核對上。

---

## 5. go1.27.4 linux-amd64 tarball sha256 重查

### 查證

- 2026-11-19 **16:52:54 CST**（HTTP Date：Thu, 19 Nov 2026 08:52:54 GMT）重新取得 `https://go.dev/dl/?mode=json`（HTTP 200）。JSON sha256 `00c8b9cdf0143ac3cc91c55166d28c6c3c08e70cd114129f76d9aa3a0e076ab9`（22898 bytes）。清單含 `go1.27.4`（stable true）與 `go1.26.11`。
- `go1.27.4.linux-amd64.tar.gz` 官方 sha256 **`7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840`**，size 70680823。
- 上一輪下載仍在 `/workspace/sec-go1274/downloads/go1.27.4.linux-amd64.tar.gz`（mtime 2026-11-19 15:50:18 +0800，size 70680823）。**16:52:59 CST** 重新計算位元組 sha256，結果與官方清單**逐字相同**。未重新下載。
- 與上一輪安全部證據及維運引用相同。

---

## 6. v0.1 與 v0.2 全部條件／判定／驗收差異；是否放寬；是否仍符合 S1～S9；L1 判定是否超出 patch

### 查證：條件與驗收變更摘要

**未放寬、且屬更正或加嚴：**

- **L1**：`GOTOOLCHAIN` 由「記錄、預期 local」升為「判定必須 `'local'`」。加嚴，見第 1 點。Go 版本字樣、GOROOT、縮小 grep 排除歷史註解等其餘 L1 條件未放寬。
- **L2**：快取雜湊段由錯誤的 `cf6b0d42…a025` 更正為 `fa608eb4…0685b`（品保 M1）。性質是改錯，不是放寬。仍「只記錄，不作判定」。獨立重算相符。
- **L3、L4**：判定條件未改（切換訊息須為 0；gosec v2.30.0 與指定 h1）。
- **L5**：硬條件仍為 Issues 0、Nosec 0、exit 0，以及 Files／Lines 須等於 merge-base。v0.2 **填入**基準 57／7485。未放寬門檻。
- **L6**：通過條件未放寬（`No vulnerabilities found.` 恰 1、`This scan also found` 為 0、exit 0、不得出現 GO-2026-6859、其他漏洞項目不通過、不得為本 CR 放寬）。v0.2 **補充**「變更前」應對 PR #37 run 44481880764（1／0／0、僅該 CVE、exit 3），**不得**用早於公告的 main 綠燈 run 當變更前。這是收緊對照，不是放寬。
- **L7**：0 fail、0 skip、pass＝基準、`-race`、TestCT_* 與 ENG-011 要求仍在。v0.2 填入暫定基準 181（本機例外已標示）並要求後續用 CI artifact。
- **L8**：原有 GOVERSION 斷言仍在；新增與 L1 對齊的 `GOTOOLCHAIN='local'` 判定。加嚴。仍待 PR 實測。

**新增或補寫、但不改本體門檻：**

- 引用改為 39 號 v0.2（含快照雜湊、D-25、簽核須寫本機雜湊、t432s1679 為轉述不得當核准）。
- 納入企劃／設計／研發／品保與審查部 CR007-R1 意見、QA-CR007-1～17、§4.1 待各部門再確認項。
- G404 樣本路徑、完整 sha256、第 12 行、分支名、推前核准要求寫入 §9.4 ⑬。
- §9.5 第 8 項（S5 時點）待確認；預先核准清單仍待使用者拍板。
- 行號引用更新為 39 號 v0.2（S1＝152 … S9＝160）。S1、S3、S4、S6～S9 在 §9.1 為逐字相符。S2 僅將「表後 §8.1」改為「39 號 v0.2 §8.1」（指向 clarifier）。S5 為忠實精簡，見第 2 點。

**未改變的本體：** patch、proposed workflow、go.mod.proposed、commit `97033905` 與 4 檔範圍。gosec 嚴重性、govulncheck 任一見至即失敗、四項 required checks、`check-latest: false`、setup-go pin 均未在本版放寬。

### 是否仍符合 39 號 S1～S9

符合。本體範圍仍在 S1 允許內；S2／S3 的 CI 證實（含 GOTOOLCHAIN 生效）改為更可檢查的判定，與 S3／S9 一致；S4 金絲雀路徑與核准條件已具體化且分支未建；S5 建議被標為建議並待確認；S6～S8 未放寬。

### L1 判定與 patch 缺口（推論，附查證基礎）

**沒有缺口。** 查證：基準 log 已含 setup-go 環境輸出 `GOTOOLCHAIN=…`；patch 已設 job 層級 `GOTOOLCHAIN: local`。推論：PR 上同一輸出應變為 `'local'`，無需新增 workflow 步驟，亦無需改 `c30369b2…`。若要把 `go env GOTOOLCHAIN` 寫進斷言步驟，那才會超出目前 patch——**CR v0.2 並未如此要求**。

---

## 7. 結論

**同意 CR-007 v0.2**（同意進入審查部複審，並在使用者核准推送／開 PR 之後進入 PR 階段）。條件仍為 39 號 S1～S9。**無必改項。** 推送、開 PR、合併、推金絲雀分支仍須使用者本人核准；任何轉述不得取代。

### 必改項

無。

### 建議項

1. **建議 39 號出 v0.3**（文件同步，非阻擋進 PR）：
   - §11（及 §12 相關列）L1 由「記錄 `GOTOOLCHAIN`」改為「判定 setup-go 環境輸出為 `GOTOOLCHAIN='local'`」（與 CR L1／L8、S3／S9 對齊）。
   - 更新 L5：基準 57／7485 已由 run 41777183872 log 副本取證。
   - 更新 L7：CI artifact 已過期，181 為品保本機暫定基準；PR／合併須改用 CI artifact。
   - 可註明安全部未登入 API 仍為 403，L5 核對依據為維運 log 副本雜湊。
2. 維持 §9.5 第 8 項待確認即可；安全部立場仍是「S3 後可改；等 S4 亦接受」。
3. 金絲雀分支僅在使用者於維運部聊天核准並綁定 SHA 之後才建立／推送。

### 待 CI 實測項

L1（含三個 Go job 為 go1.27.4 **且** `GOTOOLCHAIN='local'`）、L3、L4、L5（Issues／Nosec／Files／Lines）、L6（含 GO-2026-6859 消失、變更後 0／0／0）、L7（以 **CI artifact** 核對 pass／fail／skip）、L8（斷言步驟 + GOTOOLCHAIN）、四項 required checks 全綠。本機 gosec 金絲雀與本機斷言／govulncheck **不能**代替上述 CI。通過後安全部再出具綁定該 PR head 的書面確認；head 一變即作廢。

### 對維運五點的明確回覆（摘要）

| 點 | 回覆 | 性質 |
|---|---|---|
| 1 | CR 較嚴（判定 vs 記錄），可接受，不構成必改矛盾；建議 39 號 v0.3 同步用詞。L1 取值為 setup-go 環境輸出，不需改 patch。 | 查證不一致＋判斷／建議 |
| 2 | §9.5 第 8 項忠實呈現 39 號建議（標為建議、待確認）。立場：可在 S3 後改；等 S4 亦接受。 | 查證＋立場（建議） |
| 3 | 樣本存在、sha256 與第 12 行相符；本機 gosec 僅 G404 HIGH、Issues 1、exit 1；樣本與獨立 worktree 已刪；分支未建。命名與推前核准符合 S4。 | 查證 |
| 4 | L5 57／7485／0／0 與 log 副本相符（Files／Lines／Nosec／Issues）。L7 artifact 確已過期；181 僅可作暫定基準。不阻擋同意進 PR；PR 時須用 CI artifact。安全部 API 仍 403。 | 查證＋判斷 |
| 5 | 2026-11-19 16:52:54 CST 重查 go.dev，官方與本機 tarball 重算（16:52:59 CST）皆為 `7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840`。 | 查證 |

---

## 發現項

### F-1　39 號 v0.2 §11 對 L1 仍寫「記錄」，CR v0.2 已改為「判定」

- 嚴重度：資訊（不阻擋）
- 影響：文件用詞不一致；實質上 CR 較嚴，且與 S3／S9 相容
- 重現：對讀 CR 第 229、236 行與 39 號第 230 行
- 建議：39 號 v0.3 同步為「判定」；不必為此退回 CR v0.2

### F-2　L7 pass 數 181 非 CI artifact（artifact 已過期）

- 嚴重度：資訊（已標例外，不阻擋進 PR）
- 影響：進 PR 前的暫定基準可能與日後 CI artifact 有出入（尤其 main 若前進）
- 重現：`evidence-v0.2/02-run-41777183872-artifacts.json` 為 `total_count=0`
- 建議：維持 CR 既有要求——PR 與合併 run 必須下載 CI artifact 核對；main 前進則重取

### F-3　安全部未登入 API 取 Actions log 仍為 403

- 嚴重度：資訊
- 影響：L5／GOTOOLCHAIN 基準無法由安全部直接自 GitHub 取證，僅能核對維運副本
- 重現：2026-11-19 16:55:17 CST，job／run logs 端點 HTTP 403
- 建議：無需改 CR；若日後有授權帳號可再交叉驗證。不作為不同意進 PR 的理由

其餘：L2 雜湊更正已核對為正確，不列為缺失。本體 patch 無範圍缺口。金絲雀本機測試通過且無殘留，不列為缺失。

---

## 證據目錄

`/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/`

主要檔案：`00-meta.txt`、`01-named-hashes.txt`、`02-rebuild-sha256sum-c.txt`、`03-cr-v0.1-vs-v0.2.diff`、`03-ls-remote-canary.txt`、`04-log-independent-extract.txt`、`05-go-dl-mode-json.json` 與標頭／摘錄／tarball 重算、`06-gosec-canary.txt`（及 exit、h1、操作說明）、`07-cache-hash.txt`、`08-s1s9-v02-compare.txt`、`09-condition-catalog.txt`、`09b-L1-L8-extract.txt`、`10-unauth-job-log-403.txt`、`canary-sample/canary.go`、本報告。

**SHA256SUMS 的 sha256** 見同目錄稍後產出的 `00-sums-created.txt`（本報告寫於 SUMS 之前，不內嵌該值以免循環）。

本輪**未**改寫 39 號（僅建議 v0.3）。未推送、未留言、未建立分支。
