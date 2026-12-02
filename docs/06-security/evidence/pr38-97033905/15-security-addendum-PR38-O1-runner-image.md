# 15 號：安全部對 PR #38 觀察 O1（runner image 換版）之增補，並回應品保 QA-10(b)(c)

- **編號**：15 號（安全部增補書面）
- **性質**：對 14 號的增補，只處理 runner image 換版（品保觀察 O1）與品保 QA-CR007-10(b)(c)。**不取代、不修改** 14 號正文或其 `SHA256SUMS`。14 號對 L7 的「待證」、有條件合併意見與失效條款仍有效。
- **出具**：安全部
- **出具時間**：2026-12-01 12:59:31 Asia/Taipei（CST，UTC+8）（取值自本機 `date`）
- **任務來源**：2026-12-01 12:56 Grok Bot 轉述，記為 **relayed**。
- **綁定**：與 14 號相同——PR #38，head `9703390518f25e162a9d2a7d17bd62d5b0bea120`，base／main `00fedc2d131b58e23961df6f410776fc39dd280f`，run **46577913581**（該 run 的 `head_sha` 同為上述 head）。
- **對照書面**：
  - 14 號 sha256 `54f6f603e3ba8b2d06b698b2a175861f877458c8a509b2ea5ccb88900b45c203`；目錄 `SHA256SUMS` sha256 `f8bbd02dcb59a0a327622cd17e25cf10814b66b663c150267e15abb40694a589`（本增補出具時復核，未改寫）。
  - 品保部 `QA-CR007-PR38-head-97033905-run46577913581-2026-12-01.md`：安全部只讀、自算 sha256 `3ca49765e219116b251840764854cf98fb3c793c12f9d71699f5af0b51bd6de9`（與轉述宣稱 `3ca49765…` 相符）。未改該檔。
- **本檔雜湊**：見同目錄 `SHA256SUMS.addendum`（寫入後計算；不寫入既有 `SHA256SUMS`）。

本輪只放本機，未 commit，未在 PR 留言／review／approve／merge／push。

---

## 1. 查證（a）：本 run 與基準 run 的 runner image，以及 workflow 的 `runs-on`

### 1.1 Run 46577913581（四份 CI log 原文）

來源：本目錄 `logs/job-*.log`（14 號已存證，MCP `get_job_logs` 去圍欄後之 Actions log）。四個 job 的「Operating System」與「Runner Image」欄如下（時間戳為 log 內 UTC）。

| Job | Operating System | Runner Image | Image Version | 備註 |
|---|---|---|---|---|
| secrets-gitleaks（142404945224） | Ubuntu **26.04.1** LTS | **ubuntu-26.04** | **20261122.9.1** | Provisioner 20261111.635；Azure／southcentralus |
| sast-gosec（142404945206） | Ubuntu **26.04.1** LTS | **ubuntu-26.04** | **20261122.9.1** | 同上 Provisioner／Image Version；**AWS／us-west-2** |
| sca-govulncheck（142404944957） | Ubuntu **26.04.1** LTS | **ubuntu-26.04** | **20261122.9.1** | Azure／westcentralus |
| unit-test（142404945374） | Ubuntu **26.04.1** LTS | **ubuntu-26.04** | **20261122.9.1** | Azure／eastus2 |

Included Software／Image Release（四 job 相同）：

- `https://github.com/actions/runner-images/blob/ubuntu26/20261122.9/images/ubuntu/Ubuntu2604-Readme.md`
- `https://github.com/actions/runner-images/releases/tag/ubuntu26%2F20261122.9`

與 14 號已記錄之 L2 cache key 前綴 `setup-go-Linux-x64-ubuntu26-go-1.27.4-`、雜湊段 `fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b` 一致。sast-gosec 跑在 AWS、其餘跑在 Azure，屬 GitHub-hosted 多雲配置；**Image／Version 四 job 相同**，未見因此造成工具鏈或掃描結果分歧，不另列為缺陷。

### 1.2 Workflow 是否仍寫 `runs-on: ubuntu-latest`

在 head `97033905` 的 `.github/workflows/ci-devsecops.yml` 中，四個 job 皆為 `runs-on: ubuntu-latest`：

- 第 31 行 `secrets-gitleaks`
- 第 57 行 `sast-gosec`
- 第 94 行 `sca-govulncheck`
- 第 145 行 `unit-test`

同一四行在 base `00fedc2d` 亦為 `runs-on: ubuntu-latest`（行號因本 CR 插入 job `env`／斷言步驟而與 head 不完全相同：base 為 31、57、86、129）。PR #38 diff **未改** `runs-on` 的值。因此 image 從 24.04 換成 26.04，是 GitHub 對 `ubuntu-latest` 的滾動，**不是本 CR／本 PR 的故意變更**。

### 1.3 基準 run 41777183872 的 image（維運 log 複本）

取自維運部只讀複本 `/workspace/rebuild/cr-007/evidence-v0.2/02-run-41777183872.log`，安全部自算 sha256 `4f67d36a838a30cf11bf58ae40843f67ae8f60a9ded22f9107d1dd4c5cb97016`（與 13／14 號既引相符）。該合併 log 中四個 job 皆為：

| 欄 | 基準 run 41777183872 | 本 run 46577913581 |
|---|---|---|
| Operating System | Ubuntu **24.04.5** LTS | Ubuntu **26.04.1** LTS |
| Runner Image | **ubuntu-24.04** | **ubuntu-26.04** |
| Image Version | **20261025.353.1** | **20261122.9.1** |

與品保 O1 所寫「基準為 ubuntu24 `20261025.353`」相符（log 原文版本欄為 `20261025.353.1`）。

---

## 2. 安全判斷（b）：對 S1～S9／L1～L8 的影響與建議

查證後，**同意**下列技術判斷，並依實測略作精確化（未發現比 O1 更重大、須阻擋本 CR 或改已簽 v0.4 的影響）：

1. **工具鏈結果不受此次 image 換版左右。** 三個 Go job 仍由 `actions/setup-go` 精確 pin `go-version: "1.27.4"` 且 `check-latest: false`，job 層級 `GOTOOLCHAIN: local`；本 run log（14 號已取證）為 `go version go1.27.4 linux/amd64`、`GOVERSION='go1.27.4'`、`GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'`、`GOTOOLCHAIN='local'`，斷言步驟 success。gosec 以指定 h1 pin（L4 已 PASS）。image 預裝之系統 Go 不參與判定。
2. **L1、L3、L4、L5、L6、L8 在此實際 image（ubuntu-26.04／20261122.9.1）上的判定不因 O1 而改變**（仍依 14 號：該六項 PASS）。L5 的 Files／Lines／Nosec／Issues（57／7485／0／0）與 merge-base 基準及安全部本機重跑（對齊 CI 命令列）一致，未見因 glibc／image 套件差異導致掃描範圍或 issue 數變化。
3. **L2 依原文只記錄、不作判定。** 前綴 `ubuntu24`→`ubuntu26` 正是 L2 預見的「runner image 使 ubuntu24 段不同，記錄並轉品保」；雜湊段未變，符合 go.sum 未改。14 號發現項 F1 已記錄此事；本號將其升為對 O1 的正式判斷，不構成 L 判定失敗，也**不觸發** 14 號失效條款（head、base、本 run 結論未變）。
4. **L7** 在 14 號仍為待證（安全部未取得 CI artifact）。O1 本身不提供 L7 計數；見 §3。品保宣稱其已自 artifact 核對通過，本增補不把該宣稱寫成安全部已驗證 L7，亦不修改 14 號。
5. **S1～S9：** S1 範圍不含、且本 PR 未改 `runs-on`；S2 本 run 的工具鏈／四綠／斷言取證已在新 image 上完成。其餘項之時點（合併後、金絲雀、文件同步等）不因 image 換版而提前或放寬。未發現須改 S1～S9 條文或退回本 PR 的必改項。

**殘餘風險（低，開放項，非本 CR 必改）：** `ubuntu-latest` 會繼續隨 GitHub 滾動。未來 image 理論上可能影響非 pin 的系統套件、`-race` 執行環境或 setup-go 快取 key 前綴；目前本 run 與本機輔證未顯示功能迴歸。這是宿主映像供應與可重現性問題，不是 GO-2026-6859 修補範圍的缺口。

**建議：**

- **不動已簽核的 CR-007 v0.4**（正文、SUMS、patch、commit 皆不必為此改版）。
- 在**下一個文件 PR** 或 **CR 下一版**，於 03 號與 `01-ci-pipeline` 註記：CI runner 使用 `runs-on: ubuntu-latest`，會隨 GitHub 滾動；setup-go 快取 key 的 ubuntu 前綴會隨之改變；L2 只記錄、不作判定。
- 是否改 pin `runs-on: ubuntu-26.04`（或後續 LTS），列為**低風險開放項**，由維運部另開 SCR 評估利弊（可重現性 vs 日後須手動跟版）。**非本 CR 必改，不阻擋本 PR 的安全條件審理**（14 號之 L7 待證條件仍單獨存在）。

---

## 3. 對品保 QA-10(b)(c)（c）

品保書面 §1／§2 寫明：QA-CR007-10(b)(c)（對應 39 號 §9）**待安全部**對同一 head 的獨立重跑，且出具時尚未看到安全部對 `97033905` 的書面。

**14 號已包含該獨立重跑與書面確認**，無須因 QA-10(b)(c) 再另跑一輪。依據 14 號 §5（本機輔證；時間約 2026-12-01 12:51:38–12:52:51 Asia/Taipei；worktree 於 commit `97033905`；官方 go1.27.4＋`GOTOOLCHAIN=local`；輸出在同目錄 `local-aux/`）：

| 項目 | 14 號記載的安全部本機結果 |
|---|---|
| gosec（對齊 CI：`-fmt=text -no-fail=false -severity=high -tests ./...`，二進位為 v2.30.0 指定 h1） | exit 0；**Files 57／Lines 7485／Nosec 0／Issues 0** |
| govulncheck v1.8.0 | exit 0；`No vulnerabilities found.`；無 GO-2026-6859 |
| `go test -race -count=1 -json ./...` | exit 0；測試層級 **pass 181、fail 0、skip 0**；**TestCT_* 14** |

**侷限（14 號已寫明，此處重申）：**

- 上表是**本機輔證，不等於 CI 實測**，不得代替 L1～L8 的 CI log／artifact 判定。
- 14 號對 L7 的正式判定仍是 **待證**：安全部當時未能從 GitHub 下載 artifact 15453352784（未驗證 API 401；MCP 無 artifact 工具），故**不得**用本機 181／TestCT_* 14 把 L7 寫成 PASS。
- 品保書面 QA-7／QA-8 宣稱其已取得該 artifact 並核對 pass＝181、fail 0、skip 0、TestCT_* 14、名稱集合指紋 `fbf1bb17…8b59`。該宣稱屬品保取證範圍；**本增補不審查、不採用為安全部自己的 L7 通過**，也不改 14 號。若日後將可對照官方 digest `sha256:6bf9db2baf01d6a367b248276af4b8e1e7c2d33f45bc43afcaf8f2346be096ff` 的複本交安全部核對，再另出補記。

14 號即 39 號 S2／§9 所要求、綁定此 head 與 run 46577913581 的安全部書面（有條件）。QA-10(b)(c) 所待之「獨立重跑＋書面」在 14 號已經交付；本號只作指向與 O1 補充，不重複出具合併意見。

---

## 4. 結論（一句話的完整陳述）

O1 屬 GitHub 將 `ubuntu-latest` 自 ubuntu-24.04（基準 run 41777183872：Ubuntu 24.04.5、Image Version 20261025.353.1）滾動至 ubuntu-26.04（本 run 四 job：Ubuntu 26.04.1、Image Version 20261122.9.1），本 PR 未改 `runs-on`；對已 pin 的 Go／gosec／GOTOOLCHAIN 與已取證的 L1／L3～L6／L8、L5 基準比對無實質影響，L2 依規記錄並轉品保，**不構成缺陷、不必改已簽 CR-007 v0.4**；是否 pin `ubuntu-26.04` 列為低風險開放項、由維運另開 SCR；14 號有條件結論與 L7 待證維持不變。

---

## 5. 失效

本增補隨 14 號失效而失效（head 或 base 變動，或對同一 head 重跑結果與 run 46577913581 不同）。若僅 runner image 再次滾動但 head／run 不變，不回溯改寫本號查證表；新 run 須重新記錄 image 版本。
