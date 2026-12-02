---
文件：CI 流水線設計與分支保護
版本：v0.2.7
狀態：草稿（CR-007 已合併；待文件 PR 入庫。D-07、D-08、RR-006 既有核准未撤回）
負責角色：維運部
最後更新：2026-12-01
對應需求：NFR-004、SI-05、SEC-009、SEC-010、SEC-011
專案代號：SHORTURL
---

# CI 流水線設計與分支保護（v0.2）

> 已落地於 [444112029012/short-url](https://github.com/444112029012/short-url)（G3-R1 證據見 `evidence/`）。v0.2 反映 PR #2 工具鏈升版與合併路徑。  
> 阻擋語意對齊安全部 [`../06-security/03-ci-security-gates-v0.3.md`](../06-security/03-ci-security-gates-v0.3.md)（現行，D-07；v0.2 已由 v0.3 取代），**不得放寬**。

---

## 1. 適用範圍

| 項目 | 說明 |
|---|---|
| 技術堆疊 | Go + chi + SQLite（D-04）；短碼 base62 長度 8、CSPRNG |
| 觸發 | 對 `main` 的 Pull Request；建議另於 `push` 至 `main` 再跑（合併後確認） |
| 預算 | 零現金；僅使用免費／開源工具與 GitHub 免費額度 |
| 不適用 | 本機未推送實驗分支（仍建議開發者自跑同等指令） |

---

## 2. 工具鎖定建議（零預算）

| 掃描 | 對應 SEC | 選定工具 | 授權／成本 | 備註 |
|---|---|---|---|---|
| 機密 | SEC-011 | **gitleaks**（CLI 或 gitleaks-action） | 開源／個人與公開 repo 可用 | **另建議**啟用 GitHub **secret scanning**＋**push protection**（若 repo 可見性允許） |
| SAST | SEC-009 | **gosec** | 開源 | Go 專用；High／Critical 擋 |
| SAST（選） | SEC-009 | **CodeQL**（`languages: go`） | GitHub 免費（公開／符合條件之私有） | Job 名固定為 `sast-codeql`；非 required 亦可先加 |
| SCA | SEC-010 | **govulncheck** | 官方 Go 工具、免費 | 模組漏洞；見 §3.3 實作策略 |
| SCA（PR 輔助） | SEC-010 | **dependency-review-action** | GitHub 免費（Dependency graph） | 建議 `fail-on-severity: critical`；與 govulncheck 併用於 PR |
| 單元／靜態 | — | **`go test`／`go vet`** | 標準工具鏈 | 必跑；失敗擋合併 |
| SBOM | SEC-010 輔助 | **syft** 產 SPDX（建議）或至少確保 **`go.sum` 存在** | 開源 | 鎖定檔必存在；SBOM 產物可上傳 artifact |
| 容器映像 | — | **Trivy image** | 開源 | **有 Dockerfile 時啟用** |
| IaC／組態 | — | Checkov 或 Trivy misconfig | 開源 | **暫不適用**（尚無 Terraform）；**有 Dockerfile 時**可掃 misconfig |

### 2.1 現行版本鎖定（v0.2，PR #2 起；CR-002 自 PR #15 起；CR-005 自 PR #29 起；CR-006 自 PR #31 起；CR-007 自 PR #38 起）

| 項目 | 版本 | 理由 |
|---|---|---|
| Go toolchain（**CR-001，已由 CR-002 取代**）（`go.mod`／`setup-go`） | `go 1.27.1`／`1.27.x` | 1.22 有 GO-2025-3750；1.24 線已停止維護，標準庫修補只在受支援版本 |
| gosec（**CR-001，已由 CR-002 取代**） | `v2.29.0` | 舊版 `v2.21.4` 無法以 Go 1.25+ 編譯；`-severity=high` 不變 |
| Go toolchain（**CR-002，依 D-13，已由 CR-006 取代；[PR #15](https://github.com/444112029012/short-url/pull/15) 已於 2026-10-19 10:22（UTC+8）合併，merge commit `c341be1`**） | `go 1.27.2`／`setup-go` 三處皆精確 `"1.27.2"`、`check-latest: false` | 1.27.1 有 5 個可達標準庫漏洞（GO-2026-6617／6613／6612／6611／6603），1.27.2 已修補；禁止 `1.27.x` |
| gosec（**CR-002，依 D-13，已由 CR-005 取代**） | `v2.29.1-0.20261015133444-707f2271f665`（commit `707f2271f66579a18e1da25794b1e8012247274b`） | v2.29.0 內含 x/tools v0.49.0，讀不了 Go 1.27.2 的 export data v5；上游尚無發行版。CI 以 `go version -m` 比對 h1 `h1:KvLOP3HNC+bEcwPGBQ4mVI70uhZ/scyFgiF1IVooj40=`，不符即失敗；不得關閉 sumdb 驗證或改 `GOPROXY=direct`；`-severity=high`、`-no-fail=false` 不變。上游發行後換回發行版（C7） |
| gosec（**CR-005，依 D-19，現行；[PR #29](https://github.com/444112029012/short-url/pull/29) 已於 2026-10-27 16:37（UTC+8）合併，merge commit `db380a4`**） | `v2.30.0`（tag 指向 commit `5eb1d104ef85ff2c905c877eb600e8c1dee33a22`） | 上游已發行 v2.30.0（內含 x/tools v0.52.0），換回發行版，C7 的觸發條件成立。CI 以 `go version -m` 比對 h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`，不符即失敗；其餘規則同 CR-002 列（不得關閉 sumdb、不得改 `GOPROXY=direct`；`-severity=high`、`-no-fail=false`、`-tests` 不變）。合併後 main push run 40474778561 四綠；K4 G404 金絲雀 run 40477332321 sast-gosec 如預期轉紅（證據 `evidence/cr-005/19`–`21`，安全部 32 號結案） |
| Go toolchain（**CR-006，已由 CR-007 取代；[PR #31](https://github.com/444112029012/short-url/pull/31) 已於 2026-11-03 09:20（UTC+8）合併，merge commit `1b53fcd`**） | `go 1.27.3`／`setup-go` 三處皆精確 `"1.27.3"`、`check-latest: false` | 1.27.2 的 gosec 二進位含 GO-2026-6809（情境嚴重度低，14 日規則不適用），1.27.3 已修補，RR-012 可結案（安全部 35 號）；禁止 `1.27.x`；gosec `v2.30.0`／h1 不變。合併後 main push run 41559091290 四綠，三個 Go job 皆 `go1.27.3`、gosec 57／7485／0／0（證據 `evidence/cr-006/`）；G404 金絲雀已完成（35 號 S4）：分支 `canary/cr006-g404-red`，commit `790b1c3aeef41ae5c80d6831b4afed27cebe926e`（parent `1b53fcde`），workflow_dispatch run 41561438299，sast-gosec 如預期轉紅（`canary.go:12` G404 HIGH、Issues 1、exit code 1），分支已於 2026-11-03 09:44:26（UTC+8）刪除（證據 `evidence-canary-g404/`，SHA256SUMS `20a382d1…`） |
| Go toolchain（**CR-007，現行；[PR #38](https://github.com/444112029012/short-url/pull/38) 已於 2026-12-01 13:23:50（UTC+8）合併，merge commit `90e55d61`**） | `go 1.27.4`／`setup-go` 三處皆精確 `"1.27.4"`、`check-latest: false`；三個 Go job（`sast-gosec`、`sca-govulncheck`、`unit-test`）於 job 層級設 `GOTOOLCHAIN: local`，並在 setup-go 之後加斷言步驟「Assert Go toolchain is go1.27.4 (SCR-053)」；`secrets-gitleaks` 不設此 env | 1.27.3 的標準庫 `net/http` 含 GO-2026-6859（官方無 CVSS；次要來源 NVD／GHSA Medium 5.9；安全部 39 號情境風險低，03 號 14 日規則不適用）。1.27.4 已修補。禁止 `1.27.x`／`stable`；gosec `v2.30.0`／h1 不變；`go.mod` 不加 toolchain 行。合併後 main push run [46582647201](https://github.com/444112029012/short-url/actions/runs/46582647201) 四綠，三個 Go job 皆 `go1.27.4` 且斷言步驟通過（`go env GOVERSION=go1.27.4`、`GOTOOLCHAIN: local`）、gosec 57／7485／0／0。G404 金絲雀已完成：分支 `canary/cr007-g404-red`，commit `de0d3225d1288eea5332aff3466166128ee3b744`（parent `90e55d61`），workflow_dispatch run [46590628266](https://github.com/444112029012/short-url/actions/runs/46590628266)，sast-gosec 如預期轉紅（`canary.go:12` G404 HIGH、Summary Files 58／Lines 7500／Nosec 0／Issues 1、exit code 1；其他三項綠），遠端分支已於 2026-12-01 14:30:30（UTC+8）刪除（證據 `evidence/cr-007/canary-evidence-2026-12-01.md`）。 |
| govulncheck | `v1.8.0` | 舊版 `v1.1.3` 無法以 Go 1.25+ 編譯；`govulncheck ./...` 非零即擋，不變 |
| gitleaks | `8.21.2` | 不變 |

**維護規則**：Go 僅使用官方支援中的兩條版本線；`go.mod` 的 `go`／`toolchain` 須與 CI `setup-go` 一致；掃描器**精確釘版**（release tag 或 commit SHA，禁止 `@latest`）；升版須維持「High／Critical 擋」語意，並於 PR 說明附新舊版本對照與 CI 綠燈。

> Action 版本字串於範例檔僅供參考；**穩定後須釘定 commit SHA**（見 [`examples/ci-devsecops.yml.example`](./examples/ci-devsecops.yml.example)）。

### 2.2 執行環境與快取（記錄項，非阻擋條件）

workflow 四個 job 皆為 `runs-on: ubuntu-latest`。**`ubuntu-latest` 會隨 GitHub hosted runner 映像滾動**，不是釘死的 OS 版本。合併後 main push run [46582647201](https://github.com/444112029012/short-url/actions/runs/46582647201)（2026-12-01，head `90e55d61`）四個 job 的 Image 皆為 **ubuntu-26.04**（Version `20261122.9.1`，OS Ubuntu 26.04.1 LTS）。先前基準 run [41777183872](https://github.com/444112029012/short-url/actions/runs/41777183872)（main `00fedc2d`）為 ubuntu-24.04。

setup-go 快取 key 形如 `setup-go-Linux-x64-<ubuntuNN>-go-1.27.4-<sha256(sha256(go.sum))>`。本 run 三個 Go job 的 key 皆為 `setup-go-Linux-x64-ubuntu26-go-1.27.4-fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`（雜湊段與 go.sum 不變時的預期值相同；前綴由先前的 `ubuntu24` 改為 `ubuntu26`）。**L2（cache key）只記錄，不作為阻擋條件**；命中或未命中不作判定。是否將 `runs-on` pin 到 `ubuntu-26.04` 另案評估，不在本文件改版範圍，亦未改 workflow。

---

## 3. Job 名稱（固定；供分支保護 required checks）

下列名稱 **不得更名**（已與安全部暫定對齊）：

| Job 名稱 | 必選 | 內容摘要 | 失敗語意 |
|---|---|---|---|
| `secrets-gitleaks` | ✅ | gitleaks 掃工作區／歷史政策依實作選定（至少掃 PR diff／全 repo） | 疑似真實機密 → **exit ≠ 0，擋合併** |
| `sast-gosec` | ✅ | `gosec ./...`；依報告嚴重度判定 | **High／Critical** → 擋 |
| `sca-govulncheck` | ✅ | govulncheck；可同 job 或同 workflow 含 dependency-review | 見 §3.3 |
| `unit-test` | ✅ | `go vet ./...` ＋ `go test ./...`（建議含 race 視 CI 資源） | 測試或 vet 失敗 → 擋 |
| `sast-codeql` | 選 | CodeQL analyze（go） | High／Critical 等級發現依 CodeQL／分支規則擋（若列為 required） |

### 3.1 機密（`secrets-gitleaks`）— SEC-011

- 偵測疑似**真實**機密（雲端金鑰、私鑰、密碼、權杖）→ **一律擋**。
- 明顯測試用假值僅得經 **allowlist**（見 [`03-secrets-management-v0.1.md`](./03-secrets-management-v0.1.md)）且須安全部審核。
- **禁止**無紀錄關閉整條規則；單一路徑例外須安全部＋書面紀錄（對齊門檻文件 §2／§5）。
- 建議並行：GitHub secret scanning ＋ push protection。

### 3.2 SAST（`sast-gosec`）— SEC-009

- **High／Critical** → 流水線失敗並阻擋合併。
- Medium／Low：建立缺陷單追蹤，不強制擋（G5 前應清或接受）。
- 例外：須書面誤判理由、替代控制、核准人（安全部；高風險另呈使用者）。**不得**為「先合併」關閉規則。

### 3.3 SCA（`sca-govulncheck`）— SEC-010

對齊安全部：

| 條件 | 行為 |
|---|---|
| 已知漏洞 **Critical** | **擋** |
| **High** 且有可用修補版本，自修補發布起算 **超過 14 日**仍未升級 | **擋** |
| Medium／Low | 追蹤；不強制擋 |
| 鎖檔／SBOM | **`go.sum` 必須存在**；建議產 SPDX |

**實作策略（擇一或併用，語意不得放寬）：**

1. **主路徑（建議）**：`govulncheck` 發現 **HIGH／CRITICAL**，且漏洞條目標示有 fix／已修補版本 → **fail**（涵蓋 Critical 一律擋，以及 High 有修補之阻擋；14 日期限以「合併當下仍未升級至含修補版本」實作，CI 不放行未升級之 High+fix）。
2. **輔助（非 required）**：PR 上 `dependency-review-action`，`fail-on-severity: critical`。v0.2 起先以 compare API 探測依賴圖：回 200 才執行；暫行期間（已關閉，見下方狀態同步）未啟用時**必須**以 Actions `::warning::` 發可見警告並略過，**不得**使 `sca-govulncheck` 失敗；現行為非 200 即失敗（fail-closed）。主擋仍是 govulncheck（仍為 required，不放寬）。
   - **暫行（安全部裁示；歷史）**：非常態略過。使用者開啟 Dependency graph 後恢復 **fail-closed**（API 非 200 即失敗），並驗證 PR log 出現 `HTTP 200` 且 dependency review 實跑。**暫行失效取較早者**：2026-10-14 或 G5 送審前；到期未改回 fail-closed 則阻擋後續送審。
   - **狀態同步（2026-10-07）**：Dependency graph 已由使用者開啟，已於 [PR #6](https://github.com/444112029012/short-url/pull/6) 恢復 **fail-closed**：compare API 探測非 200 時以 `::error::` 標示並使 job 失敗（`exit 1`）；回 200 才執行 `dependency-review-action`（`fail-on-severity: critical`）。**暫行略過已關閉**；上列暫行條款保留作歷史紀錄。
3. **替代輔助（可選）**：Trivy fs，severity `CRITICAL,HIGH`，並啟用 **ignore-unfixed**（僅擋有修補者）——用於補強 High 逾修補可用仍未升之情境；若採此路徑須在啟用時寫入 workflow 註解並請安全部知悉。

修補時限政策（Critical 7 日／High 14 日等）見安全部門檻 §3；CI 阻擋為合併閘，不等同免除追蹤時限。

### 3.4 單元測試（`unit-test`）

- 必跑：`go vet ./...`、`go test ./...`。
- **SCR-032 評估（2026-10-19，維運部；尚未實作，待 CI 強化 PR）**：
  - `-race`：建議 `unit-test` 改為 `go test -race ./...`（`CGO_ENABLED=1`）。2026-10-19 於 main `24b8da0`、Go 1.27.2 本機實跑，全部套件通過、無 data race。屬**收緊**，不改 job 名。
  - gosec 納入 `_test.go`（`-tests`）：建議納入。同日以 CR-002 釘定的 gosec（h1 已核對）實跑，加 `-tests` 後掃描檔數 19→51，**全等級 0 項**、沒有分析錯誤。屬**收緊**，`-severity=high`、`-no-fail=false` 不變；日後測試檔若有誤判，一律走 CR 由安全部裁示，不得自行加 `#nosec`。
  - 兩項都會改 workflow，所以與 SCR-019、SCR-021、SCR-004 一起以獨立 CI 強化 PR 送安全部審，不放進文件 PR C。
- 建議：模組下載使用 `go.sum` 驗證；CI 快取 Go modules。
- 覆蓋率門檻非本文件強制（品保另訂）；本 job 以「通過／失敗」為合併閘。

### 3.5 SBOM／容器／IaC

| 項目 | G3 設計 |
|---|---|
| SBOM | 建議於建置 job 以 syft 產 SPDX 並上傳 artifact；**至少**版控含 `go.mod`／`go.sum` |
| Dockerfile | **有 Dockerfile 時**新增 job（例如 `image-trivy`）掃映像；Critical／High 策略對齊 SCA 精神並與安全部確認後列入 required |
| IaC | 尚無 Terraform → **暫不適用**；有 Dockerfile 時可加 Checkov 或 Trivy misconfig（非 G3 必列 required） |

---

## 4. 流水線階段（邏輯順序）

```text
checkout
  → secrets-gitleaks          （可並行）
  → sast-gosec                （可並行）
  → sca-govulncheck           （可並行；含或不含 dependency-review）
  → unit-test                 （可並行；需 Go toolchain）
  → （選）sast-codeql
  → （建議）SBOM 產製
  → （有 Dockerfile 時）映像建置＋Trivy
```

任一 **required** job 失敗 → PR 不可合併。

---

## 5. 分支保護（`main`）

| 規則 | 設定 |
|---|---|
| 直接 push | **禁止**（僅能經 PR） |
| PR 核准 | 至少 **1** 人核准 |
| Required status checks | **`secrets-gitleaks`**、**`sast-gosec`**、**`sca-govulncheck`**、**`unit-test`**；（選）`sast-codeql` |
| Force push | **禁止** |
| 管理員 | **同樣適用**（Include administrators）；若採 §5.2 方案 A，僅「PR 核准」一條允許 repo admin 經 PR 繞過並留稽核紀錄 |
| 刪除分支 | 建議限制；合併後可刪 feature 分支 |
| 線性歷史 | 建議啟用（依團隊習慣） |

### 5.2 單人擁有者的合併路徑（零預算）

背景：repo 為個人帳號所有，cloud agent 開的 PR 作者即擁有者帳號；GitHub 不允許作者核准自己的 PR，且 `enforce_admins` 開啟時管理員也不能繞過，因此「至少 1 核准」目前**沒有人能滿足**（PR #1、#2 皆 `mergeable_state: blocked`）。

| 方案 | 做法 | 優點 | 代價／風險 | 維運建議 |
|---|---|---|---|---|
| **C. 第二位真人協作者** | 邀請另一位真人（GitHub 免費帳號）為 collaborator 並負責核准 | 完全符合原規則 | 需要有第二個人；GitHub 條款不允許一人開多個免費帳號自核 | ✅ 理想首選（有人選時） |
| **A. Rulesets 拆兩條（無第二人時建議）** | 規則 1：required checks（四項）＋禁 force push＋禁刪除，**無任何 bypass**。規則 2：Require a pull request＋1 核准，bypass 名單加 Repository admin、模式選「僅限 PR」。刪除舊 Branch protection rule | 四項掃描仍不可繞過；直推仍被擋；admin 合併會在 Rules insights 留紀錄 | 「1 核准」對擁有者變成可繞過，需以書面審查補償；記入殘餘風險表；G5 前再評估 | ✅ 無第二人時採此 |
| B. 核准數改 0 | 保留 PR 必要＋四 required checks＋enforce_admins，核准數設 0 | 設定最簡單 | 平台上無任何核准紀錄，控制減弱較大 | ❌ 安全部不建議作首選 |

**補償控制（A 必做）**：每個 admin bypass 合併前，於 PR 留言貼上審查部書面「可合併」結論與四項 check 綠燈連結；合併人＝使用者本人。刪除舊 Branch protection。記入殘餘風險表（中風險：admin 可無同儕平台核准即合併）；**G5 前重新評估**是否仍需 bypass。屬控制調整，安全部已會簽建議。

> **狀態同步（2026-10-07）**：使用者已依 **D-08** 選定方案 A 並接受 RR-006（中，G5 前再評）；Rulesets 已於 2026-10-07 由使用者設定完成（ruleset 24629805 `main-required-checks`、24629854 `main-pr-review`；舊 classic 保護與舊 ruleset `main` 已刪），證據見 [`evidence/rulesets-snapshot-2026-10-07.md`](./evidence/rulesets-snapshot-2026-10-07.md)。

### 5.1 CODEOWNERS（建議路徑）

於 repo 根目錄 `.github/CODEOWNERS`（擁有者帳號於實作時填入）：

```text
# 範例；實作時替換為實際 GitHub 使用者或團隊
*                              @shorturl-maintainers
/.github/                      @shorturl-maintainers
/docs/06-security/             @shorturl-security
/docs/09-cicd-env/             @shorturl-ops
/docs/08-engineering/          @shorturl-dev
```

> 實際擁有者字串待 repo／團隊帳號就緒後由維運填入；本段為路徑建議。

---

## 6. 與安全部「與維運對齊待辦」對照（逐項）

來源：[`../06-security/03-ci-security-gates-v0.2.md`](../06-security/03-ci-security-gates-v0.2.md) §4（G3 時點之對齊紀錄，保留作歷史；現行門檻為 v0.3）。

| 待辦 | 維運回應 | 狀態 |
|---|---|---|
| 選定具體 SAST／SCA／secrets 工具與版本鎖定 | SAST=`gosec`（選 CodeQL）；SCA=`govulncheck`（＋dependency-review）；secrets=`gitleaks`。版本於啟用時釘 SHA／release tag 並記入 workflow | **文件已選定**；版本釘選待啟用 |
| 流水線 job 名稱與失敗退出碼寫入維運 CI 文件 | Job：`secrets-gitleaks`／`sast-gosec`／`sca-govulncheck`／`unit-test`；（選）`sast-codeql`。失敗＝非零退出碼／GitHub check failure | **已寫入本文** |
| 分支保護：上述 job 列為 required checks | 見 §5 | **設計已寫**；repo 就緒後啟用 |
| 例外／allowlist 存放位置與審查流程 | 見 [`03-secrets-management-v0.1.md`](./03-secrets-management-v0.1.md)；誤判／例外**不得**無紀錄關閉規則，程序指向安全部門檻文件 | **已寫入** |
| 與門檻表做一次一致性簽核 | 門檻 v0.2 與本文件 job／阻擋語意一致；維運回覆「一致性簽核通過」（2026-10-07） | **通過（書面）** |

---

## 7. 啟用檢查清單（repo 就緒後維運執行）

- [ ] 建立 `.github/workflows/`（可依 [`examples/ci-devsecops.yml.example`](./examples/ci-devsecops.yml.example) 改寫）
- [ ] 所有第三方 action **釘定 commit SHA**（勿只留浮動 major tag）
- [ ] 確認四個 required job 名稱完全一致：`secrets-gitleaks`、`sast-gosec`、`sca-govulncheck`、`unit-test`
- [ ] `main` 分支保護：禁直接 push、至少 1 核准、required checks、禁 force push、管理員適用
- [ ] （建議）啟用 secret scanning ＋ push protection
- [ ] （建議）新增 `.github/CODEOWNERS`
- [ ] 版控含 `go.mod`／`go.sum`；`.env` 已於 `.gitignore`
- [ ] 以含假值之測試 PR 驗證：gitleaks 對「真實樣式」會失敗；gosec／govulncheck／test 綠燈路徑可合併
- [x] 與安全部門檻 v0.2 一致性簽核通過（書面；2026-10-07）
- [ ] 抽查：故意引入 High SAST 或 Critical SCA 時 PR 被擋

---

## 8. 例外／誤判

- **不得**無紀錄關閉掃描規則或整條 job。
- 單一發現之誤判或路徑例外：書面理由＋替代控制＋安全部核准（高風險另呈使用者）；指向 [`../06-security/03-ci-security-gates-v0.3.md`](../06-security/03-ci-security-gates-v0.3.md) §6「例外核准流程」與 §12「禁止事項」。
- 機密掃描原則不准關閉整條規則（SEC-011）。

---

## 9. 修訂紀錄

| 版本 | 日期 | 作者 | 摘要 |
|---|---|---|---|
| v0.1 | 2026-10-07 | 維運部 | G3 設計：工具與 job 名鎖定、門檻對齊、分支保護與啟用清單 |
| v0.1.1 | 2026-10-07 | 維運部 | 一致性簽核：門檻引用改指 `03-ci-security-gates-v0.2.md`；job／阻擋語意未放寬 |
| v0.2 | 2026-10-07 | 維運部 | PR #2：Go 1.27.x、gosec v2.29.0、govulncheck v1.8.0；dependency review 依賴圖探測（暫行、須 ::warning::、G5 前改回 fail-closed）；§5.2 單人合併路徑。維運已同意安全裁示 |
| v0.2 | 2026-10-07 | 維運部 | 狀態同步（依 G4-PR3-S1、R3）：§3.3 註明已於 [PR #6](https://github.com/444112029012/short-url/pull/6) 恢復 dependency review fail-closed（非 200 以 `::error::` 失敗），暫行略過已關閉，保留歷史；§5.2 註明 D-08 已選 A、RR-006 已接受、Rulesets 已設定並指向快照證據；開頭與 §8 門檻引用改指現行 `03-ci-security-gates-v0.3.md`（v0.2 已由 v0.3 取代，§6 對齊紀錄保留 v0.2 作歷史）。檔名與版本維持 v0.2，不另升版 |
| v0.2.1 | 2026-10-19 | 維運部 | 依審查部 G4-PR15-R2：§2.1 補 CR-002（D-13）版本鎖定：Go 1.27.2、gosec pseudo-version `v2.29.1-0.20261015133444-707f2271f665`＋h1 比對，**待 PR #15 合併後生效**；CR-001 列標明現行至 #15 合併。門檻未放寬；檔名維持 v0.2 |
| v0.2.2 | 2026-10-19 | 維運部 | PR #15 已合併（`c341be1`）：§2.1 CR-002 列改為「現行」，CR-001 列標「已由 CR-002 取代」；§3.4 補 SCR-032 評估（`-race`、gosec `-tests` 實跑皆通過，建議以獨立 CI 強化 PR 實作）。門檻未放寬 |
| v0.2.3 | 2026-10-27 | 維運部 | CR-005（D-19）：§2.1 gosec 改為發行版 `v2.30.0`＋h1 比對，CR-002 列標「已由 CR-005 取代」；PR #29 已合併（`db380a4`），main 四綠，K4 金絲雀已轉紅。門檻未放寬；檔名維持 v0.2 |
| v0.2.4 | 2026-11-03 | 維運部 | CR-006：§2.1 新增 Go 1.27.3 列（PR #31 已合併，`1b53fcd`；main run 41559091290 四綠），CR-002 Go 1.27.2 列標「已由 CR-006 取代」；gosec 版本與 h1 不變。G404 金絲雀尚未執行（此句已由 v0.2.5 更正）。門檻未放寬；檔名維持 v0.2 |
| v0.2.5 | 2026-11-03 | 維運部 | 依審查部 PR33-R1：更正 v0.2.4「G404 金絲雀尚未執行」為已完成——分支 `canary/cr006-g404-red`，commit `790b1c3aeef41ae5c80d6831b4afed27cebe926e`（parent `1b53fcde`），workflow_dispatch run 41561438299，sast-gosec 失敗：`canary.go:12` G404（Severity: HIGH）、Issues 1、exit code 1；分支已於 2026-11-03 09:44:26（UTC+8）刪除；證據 `evidence-canary-g404/`（SHA256SUMS `20a382d1c50a69dfd44458b020f0370f50ca9ea8a38f0ae9f2442178d3d9c536`）。§2.1 CR-006 列同步更新。門檻未放寬；檔名維持 v0.2 |
| v0.2.6 | 2026-12-01 | 維運部 | CR-007（[PR #38](https://github.com/444112029012/short-url/pull/38) 已合併，merge `90e55d61`；main push run 46582647201 四綠）：§2.1 新增 Go 1.27.4 列（含 `GOTOOLCHAIN: local` 與 SCR-053 斷言步驟，修 GO-2026-6859），CR-006 列標「已由 CR-007 取代」；新增 §2.2 註記 `ubuntu-latest` 會滾動、目前為 ubuntu-26.04，L2（cache key）只記錄不作為阻擋條件。G404 金絲雀尚未執行（此句已由 v0.2.7 更正）。門檻未放寬；四個 required job 名稱未改；檔名維持 `01-ci-pipeline-v0.2.md`（D-25：舊版 v0.2.5 另存 `01-ci-pipeline-v0.2.5-snapshot.md`） |
| v0.2.7 | 2026-12-01 | 維運部 | 更正 v0.2.6「G404 金絲雀尚未執行」為已完成——分支 `canary/cr007-g404-red`，commit `de0d3225d1288eea5332aff3466166128ee3b744`（parent `90e55d61`），workflow_dispatch run [46590628266](https://github.com/444112029012/short-url/actions/runs/46590628266)，sast-gosec 如預期轉紅（`canary.go:12` G404 HIGH、Summary 58／7500／0／1、exit code 1；其他三項綠）；遠端分支已於 2026-12-01 14:30:30（UTC+8）刪除；證據 `evidence/cr-007/canary-evidence-2026-12-01.md`。§2.1 CR-007 列同步更新。門檻未放寬；四個 required job 名稱未改；檔名維持 `01-ci-pipeline-v0.2.md`（D-25：舊版 v0.2.6 另存 `01-ci-pipeline-v0.2.6-snapshot.md`） |
