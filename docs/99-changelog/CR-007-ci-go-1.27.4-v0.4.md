---
文件：變更申請 CR-007（CI 升 Go 1.27.4，處理 GO-2026-6859／CVE-2026-97054，併 SCR-053）
版本：v0.4
狀態：草稿，待各部門本人出具綁 v0.4 正文與新 SUMS 的書面後，再送審查部複審
負責角色：維運部
最後更新：2026-12-01
對應需求：SEC-009、SEC-010、NFR-004、SI-05；SCR-053；06-security/13 C8；06-security/03 §2／§4／§5；06-security/35（SCR-053 出處）；06-security/39（現行檔內容為 v0.3，檔名依 D-25 仍帶 -v0.1；v0.2 快照與 v0.1 快照仍在）S1～S9、§9、§10、§11
專案代號：SHORTURL
變更紀錄：v0.1｜2026-11-19｜維運部｜初稿；v0.2｜2026-11-19｜維運部｜處理審查部 CR007-R1 與各部門評估（詳 §10）；v0.3｜2026-11-19｜維運部｜處理審查部複審 #01 CR007-R2 與行號／綁定說明（詳 §10）；v0.4｜2026-12-01｜維運部｜依審查部裁示新增 §4.3 失效條款對照表，並改寫 §4.2 為 v0.3→v0.4 差異聲明（詳 §10）
---

# CR-007：CI 升 Go 1.27.4（處理 GO-2026-6859／CVE-2026-97054，併 SCR-053）

> 時區：Asia/Taipei（UTC+8）；以 Z 結尾的時間為 UTC，文中已換算。
> 本草稿與擬議 commit、patch 只存在本機：`/workspace/rebuild/cr-007/`（工作樹 `/workspace/ops-cr007`，分支 `ci/CR-007-go-1.27.4`）。**沒有 git push、沒有開 PR、沒有改 GitHub 設定或 ruleset。** `docs/06-security/`、`docs/02-architecture/`、`docs/gates/`、`docs/99-changelog/` 的原檔只讀，未改。
> 本機 `go build`／`go vet`／`go test -race`／`govulncheck` 結果僅供參考。**CI 斷言步驟尚未在 CI 實跑，一律標「待 PR 實測」，不以本機結果宣稱已驗證。** Go 1.27.4 與 `GOTOOLCHAIN: local` 是否在 CI 生效，以 PR 的 CI log 為準。
>
> 安全部意見：**現行檔內容為 39 號 v0.3**（依 D-25，同一檔名放最新版）：`docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`（本機路徑 `/workspace/projects/short-url/docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`；**不在** origin/main）。sha256 `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`；git blob `86b5f24c13208907c8c4626509453c306f3fc6ae`。287 行。mtime 2026-11-19 17:02（UTC+8）。本目錄唯讀複本：`39-cr-007-go-1274-toolchain-security-opinion-v0.3.md`（與來源位元組相同）。現行檔已改綁 CR-007 **v0.2** 正文 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121` 與維運目錄 SHA256SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`；L1 改「判定」；S1～S9 在第 152～160 行。
> **請勿把「引用 39 號 v0.2」讀成該結論已綁 CR v0.2。** 39 號 **v0.2**（快照 `docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.2-snapshot.md` 與本目錄複本 `39-cr-007-go-1274-toolchain-security-opinion-v0.2.md`，sha256 `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e`，git blob `d553c6e2685d43aeb19e9efb6db510fb6f94861a`）綁定的是 CR-007 **v0.1** 正文 `2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de` 與當時 SUMS `a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`（44 列）。對 CR v0.2 正文與 SUMS `a7657401…8b25` 的安全部書面，以 **12 號**（路徑與 sha256 見 §4）與 39 號**現行檔（內容 v0.3）**為準。
> v0.1 原文另存快照 `39-cr-007-go-1274-toolchain-security-opinion-v0.1-snapshot.md`，sha256 `94fd2f88f98667d1cf725431172f8baf12cd36eea83da84e1613fb603f18d579`，git blob `40542325aa0641e27bd767b06d6e00c6c31a8420`（與本目錄既有複本 `39-cr-007-go-1274-toolchain-security-opinion-v0.1.md` 相同）。**sha256 與 git blob 不是同一個值，不可混用。** 此前同內容初稿曾用檔名 `39-go-1274-toolchain-security-opinion-v0.1.md`（sha256 `e45aabaffd26aa780fc0cf8300a8ef5ab2e5c45a2499edabb76f159cc8aba2eb`）。
> 06-security README 現行 v0.39（本機，維運未改該檔），sha256 `fdf45c2cf55e3d1d2df50a04447f57a8e46febe45a1c3e0d7953cfbeed11bab0`。
>
> **簽核呈報須寫明：審查對照的是本機雜湊**（審查部 S4）。39 號（含現行 v0.3、v0.2 快照與 v0.1 快照）、`docs/06-security/evidence/go-2026-6859/`、`docs/06-security/evidence/cr-007-review/`、`docs/06-security/evidence/cr-007-review-v0.2/`、本 CR 目錄目前都只在本機，尚未入 origin/main。
> **授權：** 39 號 §7 所載使用者決定 t432s1679（2026-11-19 16:01，台北時間）是 Grok Bot 轉述，安全部與審查部都沒有原話。**不得**把該轉述當作推送、開 PR 或金絲雀的核准。實際授權以使用者在維運部聊天室、綁定當時完整 SHA 的原話為準；原話尚未取得（審查部 S5）。

- 提出者／日期：維運部／2026-11-19
- 類型：**標準變更**（13 號 C8，origin/main 第 115 行：後續修補版以精確釘版＋CR（標準變更）更新；03 號 §2 Go toolchain 列；39 號現行檔（內容 v0.3）§1 第 19、22 行、§6.1 第 97、99、101 行：標準變更，不是緊急變更（v0.1 為第 18～21、96～100 行；v0.2 與此段行號相同））。核准與執行依 §9.4，比照 CR-006。
- 變更內容：見 §1
- 原因與效益：見 §2
- 不變更的後果：見 §3
- 影響的需求編號：SEC-009、SEC-010（門檻不變）、NFR-004、SI-05；SCR-053（併入本 CR）
- 期望完成時間：39 號現行檔（內容 v0.3）§6.2 第 112 行（第 111 行為空行；v0.1 為第 111 行；v0.2 與此段行號相同）建議不要等到 Medium 追蹤期限（若採次要來源，自 2026-11-11 起算最遲 2026-12-11）；`sca-govulncheck` 已紅，會擋住進 main 的合併（含 PR #37）
- 附件／參考：見 §8

## 0. 基準

| 項目 | 值 |
|---|---|
| origin/main（唯讀 `git fetch` 後） | `00fedc2d131b58e23961df6f410776fc39dd280f`（Merge pull request #36，2026-11-04 13:06:16 +0800） |
| main 最近一次 ci-devsecops 綠燈 | run 41777183872（push，head `00fedc2d`，四項 success），完成 2026-11-04 13:08:38（UTC+8）。此 run 早於 GO-2026-6859 公告（2026-11-10／11），**不能**代表今日再跑仍綠 |
| 現行 go.mod | 第 3 行 `go 1.27.3`，無 toolchain 行；sha256 `3a33db764b6316b1e7a8475cd10397a83aa4f2c2c17e698cbadd604ef9d4fe25`；git blob `9fea0268558eec774e66936392a09d61828a904a` |
| 現行 workflow | sha256 `06833a314722d4bc7b436533a6268b2be29d5c56d028eeb1bfd20f9151def245`；git blob `af4c3942cf18dcd8ad892a884b16ed4c43aca47f`（與 CR-006 合併後 proposed 相同） |
| 現行 go.sum | sha256 `3965f876d7567bea9d64c956300bdfc6f6a81d54916aafaffe2f7999d5ca8b20`（本 CR 不改） |
| 現行 README.md 第 16 行 | `Go 1.27.3` 釘版句；sha256 `e374f10ecf08fcf498111fc77f8e5f77be67e8c5f272fb4c419e8220c94e8e87` |
| 現行 README.en.md 第 16 行 | 同上（英文）；sha256 `8fa33a8600db9286d12e0201cbeb9e04b88351b33afd1aa084fe2d6053302ded` |
| `.github/` | 只有 `workflows/ci-devsecops.yml` 一個 workflow。無 Dockerfile、`.go-version`、既有 `GOTOOLCHAIN` 設定（origin/main 查證） |
| 安全部證據 | `docs/06-security/evidence/go-2026-6859/`（本機 `/workspace/projects/short-url/docs/06-security/evidence/go-2026-6859/`；**尚未入** origin/main）。SHA256SUMS sha256 `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f`（66 列）。維運 2026-11-19 以 `sha256sum -c` 全部 OK |
| 本機擬議 commit（未推送） | `9703390518f25e162a9d2a7d17bd62d5b0bea120`（parent 即上列 main）。舊本機 commit `39e831bd66c265bb4b7cb7827fc9ae502c84686d` **已作廢**（僅 Grok Bot 原清單，缺 job 層級 GOTOOLCHAIN 與斷言） |
| 編號 | 已確認使用 **CR-007**。查 `/workspace/rebuild/` 與 repo docs，此前無 CR-007 |

## 1. 變更內容（現況 → 期望）

### 1.1 Workflow（origin/main `00fedc2d` `.github/workflows/ci-devsecops.yml`；行號以**套用後** proposed.yml 為準）

Grok Bot 原清單的三處 `go-version` 在 main 上是第 62、91、134 行。插入 job 層級 `env` 與斷言步驟後，行號位移如下。

| 套用後行號 | job | 內容 | 要改？ | 說明 |
|---|---|---|---|---|
| 6 | （檔頭註解） | 工具鏈釘 Go 1.27.3（CR-006…GO-2026-6809） | **改（僅註解）** | 改為「工具鏈釘 Go 1.27.4（CR-007 由 CR-006 的 1.27.3 升修補版，修 GO-2026-6859；check-latest: false）。…」同行後半與第 7～9 行不動。註解中「由 CR-006 的 1.27.3」是歷史敘述，不是釘版 |
| 29–53 | secrets-gitleaks | 無 setup-go、無 Go 版本 | **不改** | 不加 `GOTOOLCHAIN`、不加斷言 |
| 55–57 | sast-gosec | `name`／`runs-on` | 不改 | — |
| **58–59** | sast-gosec | （原本無） | **新增** | job 層級（與 `runs-on` 同層）`env:`／`GOTOOLCHAIN: local` |
| 62 | sast-gosec | setup-go SHA `40f1582…` | 不改 | — |
| **64** | sast-gosec | `go-version: "1.27.3"`（main 第 62 行） | **改** | `"1.27.4"` |
| 65 | sast-gosec | `check-latest: false` | 不改 | — |
| **66–71** | sast-gosec | （原本無） | **新增** | 步驟「Assert Go toolchain is go1.27.4 (SCR-053)」，位於 setup-go 之後、「Install gosec」之前。內容見 §1.1.1 |
| 72 | sast-gosec | Install gosec `@v2.30.0` | 不改 | — |
| 其餘 sast-gosec | Verify h1、Run gosec | 不改 | h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=`、命令列、門檻不變 |
| 92–94 | sca-govulncheck | `name`／`runs-on` | 不改 | — |
| **95–96** | sca-govulncheck | （原本無） | **新增** | job 層級 `env:`／`GOTOOLCHAIN: local` |
| 99 | sca-govulncheck | setup-go SHA | 不改 | — |
| **101** | sca-govulncheck | `go-version: "1.27.3"`（main 第 91 行） | **改** | `"1.27.4"` |
| 102 | sca-govulncheck | `check-latest: false` | 不改 | — |
| **103–108** | sca-govulncheck | （原本無） | **新增** | 同上斷言步驟，位於 setup-go 之後、「Ensure go.sum present」之前 |
| 其餘 sca-govulncheck | go.sum、govulncheck `@v1.8.0`、dependency-review | 不改 | — |
| 143–145 | unit-test | `name`／`runs-on` | 不改 | — |
| **146–147** | unit-test | （原本無） | **新增** | job 層級 `env:`／`GOTOOLCHAIN: local` |
| 150 | unit-test | setup-go SHA | 不改 | — |
| **152** | unit-test | `go-version: "1.27.3"`（main 第 134 行） | **改** | `"1.27.4"` |
| 153–154 | unit-test | `check-latest: false`、`cache: true` | 不改 | — |
| **155–160** | unit-test | （原本無） | **新增** | 同上斷言步驟，位於 setup-go 之後、「go vet」之前 |
| 其餘 unit-test | go vet、`go test -race`、ENG-011、artifact | 不改 | — |

三處 setup-go、go.mod、job 層級 `GOTOOLCHAIN: local`、三個斷言步驟，**放在同一個 commit**（39 號 S1：現行檔（內容 v0.3）第 152 行，與 v0.2 相同，v0.1 為第 151 行；39 號 §10 第 7 項（現行檔第 216 行，與 v0.2 相同；v0.1 為第 196 行））。

#### 1.1.1 斷言步驟原文（三個 job 相同；尚未在 CI 實跑，待 PR 實測）

```yaml
      - name: Assert Go toolchain is go1.27.4 (SCR-053)
        run: |
          set -euo pipefail
          got="$(go env GOVERSION)"
          echo "go env GOVERSION=${got}"
          if [ "${got}" != "go1.27.4" ]; then echo "::error::expected go1.27.4, got ${got}"; exit 1; fi
```

預期：三個 job 該步驟 log 皆有 `go env GOVERSION=go1.27.4`，步驟 exit 0；全 log 不得出現切到非 1.27.4 的 `switching to go`（與 L3／L8）。**本機沒有 GitHub Actions runner，不能也不宣稱這段已在 CI 驗證。**

### 1.2 go.mod

- 現況（origin/main 第 3 行）：`go 1.27.3`；沒有 `toolchain` 行。
- 期望：只改為 `go 1.27.4`，**不加** `toolchain` 行（39 號 S1；03 號 §2；與 CR-006 方案甲相同）。
- 擬議 sha256 `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77`；git blob `ddc87cb0e31897f13ad483ba8c018fa72dea000d`。
- `go mod tidy` 後 go.mod／go.sum 位元組不變（本機證據 `evidence-local/02-mod-tidy.txt`）。不做 `go get -u`、不改 require。
- `GOTOOLCHAIN=local` 與「go.mod 不加 toolchain 行」**相容**：local 表示使用 setup-go 提供的本機工具鏈，不要自動下載；不是在 go.mod 加 `toolchain` 行。維運於 2026-11-19 自 `https://proxy.golang.org` 取回：gosec `v2.30.0` 的 go.mod 宣告 `go 1.26.0`、無 toolchain 行（`https://proxy.golang.org/github.com/securego/gosec/v2/@v/v2.30.0.mod`）；`golang.org/x/vuln@v1.8.0`（govulncheck 所屬模組）同樣 `go 1.26.0`、無 toolchain 行（`https://proxy.golang.org/golang.org/x/vuln/@v/v1.8.0.mod`）。兩者皆低於 1.27.4，在 `GOTOOLCHAIN=local` 下 `go install` 不應為了模組自己的 go 行而去下載其他工具鏈。複本見 `modinfo/`。

### 1.3 README.md／README.en.md 第 16 行

- README.md：`go.mod` 宣告與 CI 釘版由 1.27.3 改為 1.27.4。擬議 sha256 `0ee50f61ed4469ef330bdf8cc1e0ee378b07f2b81a852c7a8ff8348f27e6d0a9`。
- README.en.md：同樣改法。擬議 sha256 `e66f2b20c9a0b81325fb59a3a2b5b3d5c2fed091518073b3ec5d3c88a8784e38`。
- 開頭「Go 1.27.x」是系列描述，不是 CI 釘版，維持不變（禁止把 setup-go 改成 `1.27.x`）。
- 納入**同一 commit**，理由：Grok Bot 原清單有這兩檔；CR-006 把 README 留到後續曾被審查部 PR33-R1 退回。39 號 v0.1 S5（第 155 行）時點寫「S4 之後」；現行檔（內容 v0.3）S5 在第 156 行（與 v0.2 相同；第 155 行為 S4）。S1 允許同一 PR 附帶與本 CR 直接對應、且不放寬門檻的說明文字，該段在現行檔第 162 行（第 161 行為空行；v0.1 為第 161 行）。維運維持同一 commit。安全部 39 號 v0.2（當時綁 CR v0.1）已書面接受；現行檔（內容 v0.3，綁 CR v0.2）與 12 號書面亦接受；審查部 S1 傾向接受。

### 1.4 與 Grok Bot 原清單的差異（明列）

Grok Bot 原清單（同一 commit）：`go.mod` 第 3 行；workflow 第 6 行註解與三處 `go-version`（當時第 62、91、134 行）；`README.md`／`README.en.md` 第 16 行；go.mod 不加 toolchain 行；SCR-053 的處理要寫進 CR。

本 CR 實際會動的內容，在該清單之外**多出**：

1. 三個 Go job 各 +2 行：job 層級 `env:`／`GOTOOLCHAIN: local`（第 58–59、95–96、146–147 行）。`secrets-gitleaks` 不動。
2. 三個 Go job 各 +6 行斷言步驟（第 66–71、103–108、155–160 行；步驟名稱與 `run` 區塊合計）。
3. 因此三處 `go-version` 的行號變為 **64、101、152**，不再是 62、91、134。

這是依 39 號 S1／S2／S9 與安全部後續補充納入，不是維運自行擴大範圍。workflow 層級 `env` 的草稿（會作用到 secrets-gitleaks）已作廢，見 `obsolete/`。

### 1.5 擬議 patch 與 commit

- 本機分支：`ci/CR-007-go-1.27.4`（`/workspace/ops-cr007`），單一 commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`，parent `00fedc2d131b58e23961df6f410776fc39dd280f`。
- 作者／提交者：`444112029012 <144210461+444112029012@users.noreply.github.com>`。**未推送。**
- `git show --stat`：4 files，31 insertions、7 deletions（workflow 28/4、兩個 README 各 1/1、go.mod 1/1）。
- `git apply --check` 對 main `00fedc2d`：**exit 0**（`patch-validation.txt`）。
- patch sha256 `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e`。
- proposed workflow sha256 `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775`；git blob `686510e37ac1c922689b4e8e7f0e72a2d049f940`。

### 1.6 不變

gosec `v2.30.0` 與 h1、步驟名稱「Verify gosec module hash (CR-002)」、govulncheck `v1.8.0`、gitleaks `8.21.2`（含 sha256）、gosec 命令列、`check-latest: false`、`cache` 設定、所有 action SHA、四個 job 名稱、ruleset、dependency-review fail-closed、go.sum、所有 require、禁止 `1.27.x`／`stable`：**全部不動、門檻不放寬。**

### 1.7 SCR-053 原文與併入方式

**出處 1（定義與建議內容）**：origin/main `docs/06-security/35-cr-006-go-1273-security-opinion-v0.1.md`（v0.1.3；sha256 `1000dd9f151f1c33f1c7a2e7b5a4480e093ea1eee1c136a2ff495311b583f38e`；git blob `06eab7f693671e910f40006a162838a18b2ba657`）§3 第 5 項，第 **31** 行：

> GOTOOLCHAIN 是否另開 CR | **另開，但不放在 CR-006。** 登錄為 SCR-053（資訊級），在每月工具檢視時追蹤。建議等 CR-006 合併、S4 完成後，再由維運提出強化 CR，內容是 workflow 設 `GOTOOLCHAIN: local`，加上第 2 項的斷言步驟，最遲在 2026-11-30 的每月檢視時決定要不要提出

同檔第 28 行（第 2 項）當時裁示「建置用 Go 版本的斷言步驟｜**這次不加**，改在後續的強化 CR 處理（見第 5 項）」。第 39 行列入 SCR-053。

**出處 2（分工更正）**：origin/main `docs/99-changelog/CR-006-closeout-record-v0.1.md` 修訂紀錄 v0.1.1（第 67 行）：維運部提出強化 CR、安全部在每月工具檢視時追蹤，最遲 2026-11-30 決定；依據 35 號 §3 第 5 項。

**出處 3（本次裁示）**：39 號 S1／S2／S9（現行檔（內容 v0.3）第 152、153、160 行；與 v0.2 相同；v0.1 為第 151、152、159 行）：SCR-053 併入 CR-007；三個 Go job 設 `GOTOOLCHAIN: local`；草稿宜補上斷言；不得只改註解、不設環境變數。

**衝突判斷**：與「go.mod 不加 toolchain 行」、不放寬門檻、不改四個 required job 名稱 **無衝突**（見 §1.2）。與 Grok Bot 原清單的差異是範圍擴大（§1.4），已依 39 號納入，不是自行決定。

## 2. 原因與效益

- GO-2026-6859（CVE-2026-97054）：stdlib `net/http` 的 MaxBytesReader 標頭競爭，可能使 HTTP/1 伺服器 panic。影響 go1.27.3，修正於 1.27.4（39 號 §3）。官方 Go vuln DB／OSV **沒有** CVSS；次要來源 NVD／GHSA 為 Medium 5.9（向量 `CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H`）。不得把次要來源寫成官方評等。
- 本機與安全部證據：main `00fedc2d` 在 go1.27.3 下 `govulncheck ./...` **exit 3**，唯一發現 GO-2026-6859；go1.27.4 下 **exit 0**，`No vulnerabilities found.`
- PR #37 head `80bac18a` 的 run 44481880764 中 `sca-govulncheck` 已紅（與測試改動無關；main 同一工具鏈同樣受影響）。39 號 **不建議**在此紅燈下合併任何進 main 的 PR。
- 39 號情境風險：**低**（現行檔（內容 v0.3）§5 第 89–93 行；v0.1 為第 88–92 行；v0.2 與此段行號相同）；14 日阻擋規則**不適用**（非 High／Critical）。
- 併入 SCR-053：關掉 `GOTOOLCHAIN=auto` 可能默默下載工具鏈的殘餘風險（35 號 R2／SCR-053），並把斷言寫進 CI。

## 3. 不變更的後果

`sca-govulncheck` 維持紅燈，進 main 的 PR（含 #37）被擋住；GO-2026-6859 繼續存在於 CI 與正式建置所用的 1.27.3 標準庫。SCR-053 若再拖到 2026-11-30 之後才決定，工具鏈自動切換的缺口仍在。

## 4. 影響分析

本節處理審查部必改 **CR007-R1**（對 v0.1 當版已補齊，審查部複審 #01 不重開該編號）與複審 #01 必改 **CR007-R2**。各列與來源書面綁定的是哪一版 CR 正文與 SUMS，見下表與附表。**不可把「引用 39 號 v0.2」讀成該書面已綁 CR v0.2**——39 號 v0.2（sha256 `03ec986f…4f9e`）綁的是 CR v0.1；現在綁 CR v0.2 的是 39 號現行檔（內容 v0.3）與安全部 12 號書面。

- 「範圍與時程」列：逐字引入企劃部評估 **v0.2**（綁定 CR v0.2 正文 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`）。
- 「架構／資料／API／UI」「實作」列：仍逐字引入設計部、研發部對 v0.1 出具的原評估列（兩部門已另出綁定 CR v0.2 正文與 SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25` 的書面確認，結論未變；見附表與 §4.1）。
- 「測試與追溯矩陣」兩列：仍逐字引入品保部.md（正式檔檔頭仍綁 v0.1）；品保本人已對 v0.2 出具複核放行（審查部複審 #01 S9 記載，綁定正文 `487eaebd…7121` 與 SUMS `a7657401…8b25`；正式檔尚未改版，審查部不阻擋）。
- 「資安」列：維運摘述。對 CR v0.2 以安全部 **12 號書面**與 39 號**現行檔（內容 v0.3）**為準；39 號 v0.2 只綁 CR v0.1，僅作沿革。11 號複核意見是佐證，不能單獨滿足 CR007-R2 (c)。
- 維運自填、審查列指向審查紀錄。

各部門書面目前綁的是 **v0.2**（或正式檔仍標 v0.1）。**各部門書面對本 v0.4 的狀態是「待各部門本人出具綁 v0.4 正文與新 SUMS 的書面」。維運不宣稱各部門已確認本 v0.4。** v0.3→v0.4 差異見 §4.2；失效條款對照見 §4.3。

**範圍說明（研發部建議，與 §1.3／§1.4 一致）：** 擬議 patch／本機 commit `97033905` 並非只改三處 setup-go 與 go.mod 的 `go` 行。同一 commit 還包含：兩個根目錄 README 第 16 行釘版句、workflow 檔頭註解、三個 Go job 的 job 層級 `GOTOOLCHAIN: local`、三個 SCR-053 斷言步驟。`secrets-gitleaks` 不加 env 或斷言。v0.2、v0.3 與本 v0.4 均**未**改該 commit、patch、`ci-devsecops.proposed.yml` 或 `go.mod.proposed`。

| 面向 | 影響描述 | 需更新項目 | 工作量 | 填寫角色 |
|---|---|---|---|---|
| 範圍與時程 | **範圍**：無影響。CR-007 把 CI 與 `go.mod` 的 Go 從 1.27.3 升到 1.27.4，同時併入 SCR-053（三個 Go job 設 `GOTOOLCHAIN: local` 並加斷言步驟），並改兩個 README 第 16 行的釘版句（CR §1.1～1.3；39 號 S1）。不新增或刪除功能，不改門檻，不改 job 名稱；`docs/01-requirements/03-scope-v0.1.md` 的 IN-01～IN-06、OUT-01～OUT-08 都不變，屬 IN-06「文件與流程」既有範圍內的維護。**時程**：只列文件裡已寫明的時點，不填估算。（1）CR 沒有訂死的提出或合併日期：CR v0.2 第 30 行「期望完成時間」只引 39 號 §6.2，建議不要等到 Medium 追蹤期限，該期限若採次要來源是 2026-12-11（條目發布 2026-11-11 起算），若從本專案首次偵測起算是 2026-12-19；兩個日期都是安全部的推算，不是已排定的日期；（2）合併由使用者本人執行（CR §9.4 ⑪），日期仍須使用者拍板後才排定，CR 沒有寫實際日期，目前**沒有排定日期**，本列不填；（3）G404 金絲雀合併後 7 日內完成（39 號 S4；CR §9.4 ⑬），且推分支前須使用者核准；（4）S5 的文件改版：39 號 v0.2 S5 把它拆開。根目錄 README 釘版句隨本體 commit（安全部已書面接受）；03 號 §2 與 01-ci-pipeline §2.1 的時點，v0.1 是「S4 之後」，v0.2 安全部**建議**改成「S3 之後即可」，等 S4 亦接受；CR v0.2 §9.5 第 8 項列為待確認，§9.4 ⑭ 尚未改成新時點，所以目前**未定案**，這一項不論哪一種都是條件時點，不是已排定的日期；（5）S6 在 G5 前把部署清單改成 1.27.4，沒有具體日期；（6）相依關係：PR #37 要等 CR-007 進 main 才能合併（39 號 S8），所以 CR-007 的合併日期會連動 PR #37。（6）是相依，不是新增里程碑。SCR-053 原定 2026-11-30 前決定的檢視期限，改由 CR-007 執行（CR v0.2 §1.7、§3；39 號 v0.2 已不再寫這句，以 CR §1.7 為準），該日期不再另算。（7）G404 金絲雀 v0.2 補上樣本路徑 `internal/cr007canary/canary.go` 與本機樣本 sha256（CR §9.4 ⑬）；分支名 `canary/cr007-g404-red`、合併後 7 日內、推分支前須使用者核准，都與 v0.1 相同，未改時程。以上都是條件期限或相依，不是里程碑。CR-007 不改 `docs/00-charter/02-preliminary-schedule-v0.1.md` 的任何一列（該檔日期本來就標明是粗估目標，不是實際排程） | 無（`03-scope`、`00-charter`、`02-preliminary-schedule` 都不必改版） | 企劃部 0（不需改文件）；其他部門工作量由各部門自填 | 企劃 |
| 架構／資料／API／UI | 無影響。設計文件（docs/02-architecture、03-data、04-api、05-ui-ux）都沒有寫 Go 版本；ADR-001A 只定「Go＋chi」，沒有釘版本。設計所依賴的標頭上限（`MaxHeaderBytes`＋4096 B 緩衝、`DefaultMaxHeaderValueCount`＝500、431）在 1.27.3 與 1.27.4 的 net/http 原始碼中相同；1.27.4 對 `net/http/server.go` 的改動只涉及 `http.MaxBytesReader` 觸發後的連線關閉時機，本專案建立本文上限用 `io.LimitReader`，不經此路徑 | 無 | 0 | 設計 |
| 實作 | **低影響，不必改 .go。** 在 main 00fedc2d 的 detached worktree 套用 patch 後，以官方 Go 1.27.4（tarball sha256 已對照 go.dev 核對）執行 `go mod verify`／`go build`／`go vet`／`gofmt -l`／`go test -race`／`go test -count=1 -json` 全部 exit 0：10 個套件 pass、1 個無測試檔（internal/ports）、181 個測試（頂層 106＋子測試 75）全部 pass，fail 0、skip 0；`gofmt -l` 無輸出（41 個 `.go` 檔）；`go mod tidy` 後 go.mod／go.sum 位元組不變，也沒有加上 toolchain 行；模組圖 27 個模組與變更前完全相同；專案 govulncheck 在 1.27.4 下不再列出 GO-2026-6859（`No vulnerabilities found.`，exit 0）；gosec v2.30.0 能正常載入 go 1.27.4 的 module（本機 Files 57、Lines 7485、Issues 0、無 Golang errors；此數字不得代替 CI L5 基準）。副作用：Go 1.27.3 或 1.27.2＋`GOTOOLCHAIN=local` 的 build／vet／test／gosec／govulncheck 都會因 `go.mod requires go >= 1.27.4` 失敗；預設 `GOTOOLCHAIN=auto` 則會自動下載 go1.27.4（需能連 proxy.golang.org） | 程式碼：不適用（0 個 .go 檔）。開發環境：本機 Go 須升到 ≥ 1.27.4，或改用 `GOTOOLCHAIN=auto`（合併前由維運通知，見 §6 R6）。根目錄 README 釘版句已納入本 CR 同一 commit（§1.3），研發部沒有額外程式或文件工作；與 39 號 S5「S4 之後」時點是否接受，由安全部／審查部決定 | 程式碼 0；開發者本機升級 Go 屬環境作業，不計入程式碼工作量 | 研發 |
| 資安 | **同意進入 PR 階段，附既有條件 S1～S9，必改項無。** 對 CR-007 **v0.2** 正文與 SUMS：以安全部 12 號書面（`/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/12-security-written-confirmation-CR-007-v0.2.md`，sha256 `2c8fe9993ce1694898d51030b4bc74eb6c8ed2c5d05ee6dec502c9d2413d6bf3`，綁定正文 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121` 與維運 SHA256SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`）為準——確認 39 號 §10 第 1～11 項對 v0.2 仍成立（第 1～4、6～11 項 PASS；第 5 項設計與本機模擬 PASS、CI 實測部分待 L8），並**明示接受** L1／L8 將三個 Go job 的 setup-go 環境輸出 `GOTOOLCHAIN='local'` 升為判定（不需改 patch；殘餘風險為 setup-go 若不再列印該欄可能誤失敗，待 CI 實測）。39 號現行檔（內容 v0.3，sha256 `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`，287 行）已改綁 CR v0.2 與 SUMS `a7657401…8b25`，L1 改「判定」，S1～S9 在第 152～160 行。11 號複核意見（同目錄 `11-security-review-CR-007-v0.2.md`，sha256 `2ed94afce1bb7dcc4bf137147a89596555a7f8e2bf97ab38ed2990e8c03e42d8`）是佐證，沒有檔頭綁定欄、也沒有明寫「接受 L1／L8 升為判定」，**不能單獨滿足**審查部 CR007-R2 (c)。39 號 **v0.2**（sha256 `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e`）綁定的是 CR **v0.1** 正文與當時 SUMS `a31ada44…20e6`，不得讀成已綁 v0.2。風險仍判定為低，屬標準變更，非緊急。本機驗證不能代替 CI。推送、開 PR、合併、推金絲雀都要使用者本人核准，不是安全部決定。03 號 §2 改版由安全部依 S5 辦理（現行檔建議於 S3 之後即可，不必等 S4；等 S4 亦接受，見 §9.5，待確認）。 | 03 號 §2（S5；時點見 39 號現行檔建議，待確認）；合併前對實際 PR head 依 S2／§9 出具書面確認 | 見 12 號與 39 號現行檔（內容 v0.3） | 安全 |
| 環境／部署／監控 | CI 釘 1.27.4；本機 `env-go1274.sh` 草稿；G5 清單改 1.27.4（S6）。patch 範圍含兩個 README、workflow 註解、`GOTOOLCHAIN: local`、SCR-053 斷言（§1.4），本體同一 commit。G404 金絲雀樣本已在本機備妥（路徑與 sha256 見 §9.4 ⑬），**尚未**建分支、尚未推送。 | 01-ci-pipeline v0.2.6 草稿（本目錄，不改 repo 原檔；本次未另出 v0.2.7）；G5 清單（S6，G5 前） | 本 CR 起草＋後續 ⑭ | 維運 |
| 測試與追溯矩陣 | **CR PR 內無影響**：不改 `.go` 檔與測試；矩陣 02 號沒有任何列把 Go 修補版號當成判定內容（`git grep -nE '1\.27\.3' 00fedc2d -- docs/07-testing` 命中的只有 box 環境說明、G4 階段的歷史紀錄、矩陣的 CR-006 列與 21 號 CR-006 驗收結論，皆為當時事實，不改）。SEC-009、SEC-010、NFR-004、SI-05 的判定不變，但 **G5 舉證須改引用 CR-007 合併後的 run**。品保本機參考（2026-11-19，全新 clone）：main `00fedc2d` 以 Go 1.27.3 與擬議 commit `97033905` 以 Go 1.27.4，`go test -race -count=1` 都是 181 pass／0 fail／0 skip，測試名稱集合相同（指紋 `fbf1bb17…8b59`），CT 14、ENG-011 PASS，`-coverpkg=./...` 都是 80.9%。合併後在矩陣下一版 §8 流程類補 CR-007 一列（**非阻擋**），另出 CR-007 驗收結論檔 | CR PR 內：無。合併後：02 號下一版 §8 加 CR-007 列；新增 07-testing 22 號（CR-007 驗收結論，建議檔名 `22-CR-007-qa-acceptance-v0.1.md`）；README 索引同步；證據入庫 `docs/07-testing/evidence/cr-007/`（推送須使用者核准） | 驗收比對與結論檔約 0.5 人日；矩陣一列約 0.1 人日 | 品保 |
| 測試策略（06）／測試案例（07）／DoD（08）／任務對照（09） | 無影響：不依賴 Go 修補版號，層級、工具類別、門檻不變 | 無 | 0 | 品保 |
| 審查（複審） | 見（1）`/workspace/review-CR007-v0.1-2026-11-19.md`（sha256 `52f9f3722216a78beb0db366da5125e00e686e78e94e5e428a8ae62b15eb01ab`，git blob `b7842add53042dbb5bcd4395f52f3be49b888a6f`），對 v0.1 退回（CR007-R1）；（2）`/workspace/review-CR007-v0.2-recheck-01-2026-11-19.md`（sha256 `ae633277767afac3bef5e10de1b1b97d8a4a3cf4989ae8dd56e3d22107007495`，git blob `4e34fbfb920d8241176d66cd52f5bef1f7bd1461`），對 v0.2 複審 #01 退回（必改 CR007-R2）。**本 v0.4 待各部門出具綁 v0.4 的書面後再送複審。** 審查通過也只代表可送使用者簽核，不是可合併。 | 複審只看受影響段落（含本節、§4.2、§4.3、39 號行號與綁定說明、§9.3／§9.5）與各部門綁 v0.4 的書面 | — | 審查 |

各部門評估原件與對 v0.2 的確認書面（維運只讀，未改他部門檔案；`impact/` 不列入本目錄 SHA256SUMS，sha256 寫在本表。下列雜湊為維運 2026-11-19 以 `sha256sum` 實測，與各部門宣稱相符）：

| 角色 | 路徑 | 檔案 sha256 | 綁定對象（須寫明是哪一版 CR 正文與 SUMS） |
|---|---|---|---|
| 企劃部（評估 v0.2；§4「範圍與時程」列改引本檔） | `/workspace/rebuild/cr-007/impact/企劃部.md`（現檔 v0.2） | `df155b36b5ddecd4b5f6da20bd6697837e2a7819810402ef998e6f30f646ad3b` | **CR v0.2 正文** `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`（企劃自算相符）。對照的 39 號是 **v0.2**（`03ec986f…4f9e`，該版綁的是 CR v0.1，企劃評估本身綁的仍是 CR v0.2 正文）。前一版評估 v0.1 檔案 sha256 `2e9b69883c974a427674acecb347e986fc0b346957a2e2ed02d4ace9a50c1f7b`，已由本 v0.2 取代（備份 `/tmp/plan-cr007-v0.1.md`） |
| 設計部（原評估；§4 設計列仍引本檔原文） | `/workspace/rebuild/cr-007/impact/設計部.md` | `40775d22782bb9dda1a17a1a94efdc04a89519bff6015aa1ba5b72b5f64fa7de` | 原評估綁 **CR v0.1** 正文 `2e367133…f2de`＋patch `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e`（未改） |
| 設計部（對 v0.2 的書面確認） | `/workspace/rebuild/cr-007/impact/設計部-確認-CR-007-v0.2.md` | `3193d6777587bf805a7ca6b662cd24b5070872547a53888c187b2858e00fb377` | **CR v0.2 正文** `487eaebd…7121` 與 SHA256SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`；並核對 patch／proposed.yml／commit `97033905` 未變。結論：沿用「無影響」，工作量 0 |
| 研發部（原評估；§4「實作」列仍引本檔原文） | `/workspace/rebuild/cr-007/impact/研發部.md` | `d2037a5335fe2e513cdc4740cb6e0e9b574341d1eb1f7ac9c51b83b6f88b8a6d` | 原評估綁 **CR v0.1** 正文 `2e367133…f2de` 與當時 SUMS `a31ada44…20e6`；證據目錄 SUMS `ea39fed04c93f11d7e4aafd9290ad2864d24cb3c20f1ed91b5f251997e7d41e6`（50 列，`-c` 全 OK） |
| 研發部（對 v0.2 的書面確認） | `/workspace/rebuild/cr-007/impact/研發部-v0.2-確認.md` | `074f8ec9b9f05b956a697a3a2c039f292da803071c94f7917b68c311a7a647a0` | **CR v0.2 正文** `487eaebd…7121` 與 SHA256SUMS `a7657401…8b25`（64／64 OK）；擬議 commit `97033905`、patch、proposed.yml、go.mod.proposed 未變。證據 `impact/rd-evidence-v0.2/SHA256SUMS` sha256 `0b67bc47fa3931aacddc0c56960db6f2902a79b879a8c27d1cd346d5c505e941`（8 列，`-c` 全 OK）。結論不改變 |
| 品保部（正式檔；§4 兩列與 §9.3 QA-CR007-1～17 仍引本檔原文） | `/workspace/rebuild/cr-007-qa/品保部.md`（檔頭仍標 v0.1） | `7bc05b0b2d266be6bbea7dd7cbf52623c387a805e696f52fb63b5c68e960f81d` | 正式檔綁 **CR v0.1** 正文 `2e367133…f2de` 與當時 SUMS `a31ada44…20e6`；其證據目錄 SHA256SUMS sha256 `6e69f2f05b4dd29532ce5f79ceb5675e7084a14c34c2a1a4eb633a58ac80641a`（24 列，`-c` 全 OK）。品保本人已另對 **v0.2** 出具複核放行（審查部複審 #01 S9：綁定正文 `487eaebd…7121` 與 SUMS `a7657401…8b25`；M1／M2 關閉；§4 兩列與 QA-CR007-1～17 逐字 0 差異）。正式檔尚未改版，審查部 S9 不阻擋 |
| 安全部 12 號（對 v0.2 的書面；滿足 CR007-R2 (c)） | `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/12-security-written-confirmation-CR-007-v0.2.md` | `2c8fe9993ce1694898d51030b4bc74eb6c8ed2c5d05ee6dec502c9d2413d6bf3` | **CR v0.2 正文** `487eaebd…7121` 與維運 SHA256SUMS `a7657401…8b25`，以及未變的 patch／proposed.yml／go.mod.proposed／commit `97033905`。確認 §10 對 v0.2 仍成立，並接受 L1／L8 升為判定。同目錄 `SHA256SUMS.addendum` sha256 `3c1d6f8c6134fce47585578882e0bd53db420ee9ea66c3b1fd8805e9db0a0ac5`（列有本檔）；原 SHA256SUMS `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b`（21 筆，`-c` 全 OK，本確認未列入亦未改） |
| 安全部 11 號（佐證複核意見，**不能單獨滿足** R2 (c)） | 同目錄 `11-security-review-CR-007-v0.2.md` | `2ed94afce1bb7dcc4bf137147a89596555a7f8e2bf97ab38ed2990e8c03e42d8` | §0 查證表有核對 CR v0.2 正文與 SUMS `a7657401…`（PASS），但沒有檔頭綁定欄，也沒有明寫「接受 L1／L8 升為判定」。請以 12 號為準，11 號當佐證 |
| 安全部 39 號現行檔（內容 **v0.3**，檔名依 D-25 仍帶 -v0.1） | `/workspace/projects/short-url/docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`（本目錄唯讀複本 `39-cr-007-go-1274-toolchain-security-opinion-v0.3.md`） | `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`（git blob `86b5f24c13208907c8c4626509453c306f3fc6ae`；287 行） | **已改綁 CR v0.2** 正文 `487eaebd…7121` 與 SUMS `a7657401…8b25`；L1 改「判定」；S1～S9 在第 152～160 行。06-security README 現行 v0.39 sha256 `fdf45c2cf55e3d1d2df50a04447f57a8e46febe45a1c3e0d7953cfbeed11bab0`（維運未改該檔） |
| 安全部 39 號 **v0.2**（沿革；綁的是 CR v0.1） | 快照 `docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.2-snapshot.md`；本目錄複本 `39-cr-007-go-1274-toolchain-security-opinion-v0.2.md` | `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e`（git blob `d553c6e2685d43aeb19e9efb6db510fb6f94861a`） | 綁定 **CR v0.1** 正文 `2e367133…f2de`、當時 SUMS `a31ada44…20e6`（44 列）、patch `c30369b2…`、commit `97033905`、base `00fedc2d`。核對證據 `docs/06-security/evidence/cr-007-review/`，SUMS sha256 `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5`（66 列，`-c` 全 OK）。**不得讀成已綁 CR v0.2** |
| 審查部（對 v0.1） | `/workspace/review-CR007-v0.1-2026-11-19.md` | `52f9f3722216a78beb0db366da5125e00e686e78e94e5e428a8ae62b15eb01ab`（blob `b7842add53042dbb5bcd4395f52f3be49b888a6f`） | 綁定 v0.1 正文 `2e367133…f2de`；結論退回（CR007-R1） |
| 審查部（對 v0.2 複審 #01） | `/workspace/review-CR007-v0.2-recheck-01-2026-11-19.md` | `ae633277767afac3bef5e10de1b1b97d8a4a3cf4989ae8dd56e3d22107007495`（blob `4e34fbfb920d8241176d66cd52f5bef1f7bd1461`） | 綁定 v0.2 正文 `487eaebd…7121` 與 SUMS `a7657401…8b25`；結論退回（必改 CR007-R2）。本 v0.4 待各部門出具綁 v0.4 的書面後再送複審 |

影響分析清單（維運更新，已對照各部門書面）：

- [x] 需求規格：不預期新增／作廢需求編號（企劃部同意；SEC-009、SEC-010 由安全部定義，企劃不評）
- [x] 範圍、時程：標準變更，無正式環境事故（企劃：範圍無影響；時程只列文件已寫明的時點與相依，不填估算）
- [x] CI/CD：本 CR 本體
- [x] 使用者文件：根目錄 README 釘版句（§1.3；安全部 39 號 v0.2（當時綁 CR v0.1）與現行檔（內容 v0.3，綁 CR v0.2）以及 12 號均接受同一 commit）
- [x] 部署與回滾：§7；G5 清單 S6
- [x] 威脅模型、API、資料模型、UI：設計部結論無影響
- [x] 資安需求／殘餘風險：39 號現行檔（內容 v0.3）不開新 RR；GO-2026-6859 以本 CR 關閉（39 號 §11／§12）。39 號 v0.2 就此點結論相同，但該版綁的是 CR v0.1
- [x] 測試與追溯矩陣：品保結論為 CR PR 內無影響；G5 舉證改引用合併後 run；矩陣下一版加列非阻擋

### 4.1 各部門對 v0.2 的重新確認結果（CR007-R2）

各部門對 **v0.1** 出具的原評估，綁定正文 sha256 `2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de`（部分並綁當時 SUMS `a31ada44…20e6`）。v0.2、v0.3 與本 v0.4 **都未改**擬議 commit／patch／proposed.yml／go.mod.proposed。審查部複審 #01 必改 CR007-R2 要求各角色書面綁定 v0.2 正文 `487eaebd…7121` 與 SHA256SUMS `a7657401…8b25`。下列為已取得的對 v0.2 的結果（維運實測 sha256 與宣稱相符）。**這些書面綁的是 v0.2（或正式檔仍標 v0.1），不是本 v0.4。各部門書面對 v0.4 的狀態是「待各部門本人出具綁 v0.4 正文與新 SUMS 的書面」。** 審查部已裁示不接受以維運差異聲明代替各部門書面（見 §4.2、§4.3）。維運不代寫、不轉述代替各部門結論。

| 角色 | v0.2 確認狀態 | 說明 |
|---|---|---|
| 企劃部 | **已出具評估 v0.2** | `impact/企劃部.md` sha256 `df155b36…ad3b`，綁定 CR v0.2 正文 `487eaebd…7121`。範圍結論不變（無影響；無新增或改動已排定里程碑）。本 v0.3 已逐字改引該列，附表 sha256 改為 `df155b36…`。S5 時點列為未定案的條件時點；金絲雀樣本路徑只是補細節，時程不變；已刪除不存在的「39 號第 209 行」引用，改引 CR §1.7、§3 |
| 設計部 | **已確認** | 書面 `/workspace/rebuild/cr-007/impact/設計部-確認-CR-007-v0.2.md`，sha256 `3193d6777587bf805a7ca6b662cd24b5070872547a53888c187b2858e00fb377`，綁定 v0.2 正文與 SUMS `a7657401…8b25`。原評估 `impact/設計部.md` 未改（`40775d22…a7de`），§4 設計列仍為該原文。結論：沿用「無影響」，工作量 0。設計部並自行下載官方 tarball，sha256 `7226736c…4840` 與 CR 記載相同 |
| 研發部 | **已確認** | 書面 `/workspace/rebuild/cr-007/impact/研發部-v0.2-確認.md`，sha256 `074f8ec9b9f05b956a697a3a2c039f292da803071c94f7917b68c311a7a647a0`，綁定 v0.2 正文與 SUMS `a7657401…8b25`。證據 `impact/rd-evidence-v0.2/SHA256SUMS` sha256 `0b67bc47…e941`（8 列，`-c` 全 OK）。結論不改變；§4「實作」列與原評估第 22 行位元組相同。行號建議已納入本 v0.3（見開頭與 §1、§2 對 39 號現行檔行號的更正） |
| 品保部 | **已對 v0.2 複核放行（正式檔未改版）** | 正式檔仍為 v0.1（`7bc05b0b…f81d`，綁 v0.1）。審查部複審 #01 S9：品保本人已對 v0.2 出具綁定正文 `487eaebd…7121` 與 SUMS `a7657401…8b25` 的複核放行（M1／M2 關閉；§4 兩列與 QA-CR007-1～17 逐字 0 差異），正式檔未改版不阻擋。本 v0.3 依 S9 在 CR 自己的 L7 文字改寫為「品保部.md §1 第 5 項」；§9.3 逐字引入的 QA 原文未改，見 §9.5 |
| 安全部 | **已出具綁 v0.2 的書面** | 以 12 號為準（sha256 `2c8fe999…6bf3`）：§10 第 1～11 項對 v0.2 仍成立，並接受 L1／L8 將 `GOTOOLCHAIN='local'` 升為判定。11 號（`2ed94afc…42d8`）只是佐證，不能單獨滿足 R2 (c)。39 號現行檔（內容 v0.3，`35766d4a…740a`）已改綁 CR v0.2 與 SUMS `a7657401…`，L1 改「判定」。39 號 v0.2（`03ec986f…4f9e`）綁的是 CR v0.1，不得讀成已綁 v0.2 |

### 4.2 v0.3→v0.4 差異對各部門書面的影響

本節是維運部對 v0.3→v0.4 差異的說明，**不是**各部門對 v0.4 的確認。完整 diff 見 `CR-007-ci-go-1.27.4-v0.3-to-v0.4.diff`。v0.2→v0.3 的差異聲明仍見 v0.3 正文（另存 `CR-007-ci-go-1.27.4-v0.3.bak.md`，與 `CR-007-ci-go-1.27.4-v0.3.md` 位元組相同）及 `CR-007-ci-go-1.27.4-v0.2-to-v0.3.diff`。

**未變（維運 2026-12-01 核對，雜湊與 v0.1／v0.2／v0.3 記載相同）：**

- patch `c30369b2c6391b6f6075ff4f7a788012b2aab9896ee169ff54749fec258bbe9e`
- `ci-devsecops.proposed.yml` sha256 `7d37e6d8bb7f9959604c2c2a46fd47584677d84a7a21e3a918393bd97c6d1775`
- `go.mod.proposed` sha256 `c2041f9125f0af30796df39a61ea37bee7aa0983f42ee4e18b7c588e4f2f8c77`
- 擬議 commit `9703390518f25e162a9d2a7d17bd62d5b0bea120`（parent `00fedc2d131b58e23961df6f410776fc39dd280f`）

**v0.4 實際改動的段落（僅 CR 文件與目錄清單；不含擬議本體）：**

| 區塊 | 改了什麼 | 是否觸及各部門評估主題（範圍／日期／金絲雀／S6 時點／程式碼面／L 判準／patch／commit） |
|---|---|---|
| 檔頭 | 版本改 v0.4；最後更新 2026-12-01；狀態改為待各部門出具綁 v0.4 的書面後再送複審；變更紀錄加 v0.4 一筆 | 程序與版本紀錄 |
| §4 開頭與 §4.1 | 明寫各部門書面對 v0.4 的狀態是「待各部門本人出具綁 v0.4 正文與新 SUMS 的書面」；並將「未改 commit／patch／proposed」的敘述延伸至本 v0.4。不改各列已引入的他部門原文，也不改引用他部門書面的版本字樣 | 不改評估主題、不改金絲雀／S6 時點／L 判準 |
| 本節 §4.2 | 改寫為 v0.3→v0.4 差異聲明，並記錄審查部裁示 | 程序說明 |
| §4.3（新增） | 各部門書面失效條款對照表（條款原文與行號以 `grep -n` 對現檔實測；字面判斷附「最終由該部門本人判斷，維運不代判」） | 程序說明；不改本體 |
| §9.5 與正文中指現行版本的字樣 | 同步為 v0.4，並將第 1、2 項改為待出具綁 v0.4 的書面（審查部已裁示）。金絲雀時點、S6／S5 的 03／01 時點、L 判準未改 | 僅版本與書面狀態；不改時點與判準 |
| §10 修訂紀錄 | 新增 v0.4 列（2026-12-01，Asia/Taipei） | — |
| §8 附件表 | 修正 §8 附件表（v0.3 遺留） | 程序說明 |

**審查部裁示（2026-12-01 轉達；維運照錄，不自創規則）：** 審查部不接受「綁 v0.2 的書面＋維運寫的差異聲明」作為複審基礎。原因：差異聲明是維運自己寫的，不是各部門本人的專業結論，不得由維運代判「評估不受影響」。判準以各部門自己書面寫的失效條款為準，維運無權宣布作廢或續效。該裁示要求企劃、設計、安全、品保各出一份綁當時正文與當時 SUMS 的書面；研發部失效條款只在技術內容改變時，但「技術內容是否改變」由研發部自己判斷，並由研發部本人出具書面。該裁示原針對 v0.3 正文 `88a5e7c44dda1edad8d69a6d660f56f509759b52e7bf6537940c7dde821c27e1` 與當時 SUMS `3df57bc6a7d14cf23beb21ccfc092010f3a438032745063da8c12e14e0548084`。本 v0.4 正文與新 SUMS 的 sha256 將再變更，故各部門書面須綁 **v0.4 正文與新 SUMS**，不是 v0.3。

**各部門書面對本 v0.4 的狀態：** 待各部門本人出具綁 v0.4 正文與新 SUMS 的書面。**本 v0.4 不得自稱已獲各部門確認。** 條款原文、所綁雜湊與字面是否落入，見 §4.3；最終由該部門本人判斷，維運不代判。

### 4.3 各部門書面失效條款對照表

本表由維運部依各部門現檔，以 `grep -n` 實測行號後逐字摘錄失效條款，供後續版次檢查，避免再誤判。**本表不是各部門對 v0.4 的確認，也不是維運宣布某份書面已作廢或仍有效。** 最終是否失效、是否須重出書面，由該部門本人判斷。行號對應 2026-12-01 當下的現檔。下列「檔案 sha256」為維運同日以 `sha256sum` 重算，與各部門宣稱及 CR v0.3 §4 附表相符。

| 部門 | 書面檔路徑 | 該書面目前綁的 CR 版本與正文 sha256 | 綁的 SUMS | 該書面自己寫的失效條款（逐字引用，行號以 `grep -n` 對現檔實測） | 依條款字面看 v0.4 是否落入（最終由該部門本人判斷，維運不代判） |
|---|---|---|---|---|---|
| 企劃部 | `/workspace/rebuild/cr-007/impact/企劃部.md`（評估 v0.2；檔案 sha256 `df155b36b5ddecd4b5f6da20bd6697837e2a7819810402ef998e6f30f646ad3b`） | CR-007 **v0.2** 正文 `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.2.md`，sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`（該檔第 15～16 行） | 該書面未載明綁定 SUMS | 第 21 行：「本評估只適用於上面這個版本；CR-007 再修改時，須由企劃部重新確認。」第 41 行整行：「- S5 的 03／01 文件時點是安全部與維運部的流程決定；企劃部沒有異議，不論採「S3 之後」或「S4 之後」都不改變範圍，也不新增里程碑。若最後定案的日期或順序與此不同，或 CR 再改，請通知企劃部重新確認。」 | 本 v0.4 修改 CR 正文（新增 §4.3、改寫 §4.2、補版本紀錄），依第 21 行「CR-007 再修改時」與第 41 行「CR 再改」的字面，落入須由企劃部重新確認的範圍。最終由企劃部本人判斷，維運不代判。 |
| 設計部 | `/workspace/rebuild/cr-007/impact/設計部-確認-CR-007-v0.2.md`（對 v0.2 的書面確認；檔案 sha256 `3193d6777587bf805a7ca6b662cd24b5070872547a53888c187b2858e00fb377`） | CR-007 **v0.2** 正文 `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.2.md`，sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`（該檔第 6 行） | 同目錄 SHA256SUMS sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`（該檔第 7 行；失效條款原文未點名 SUMS） | 第 25 行：「本確認綁定上列 CR v0.2 正文、patch、proposed.yml 與 commit。其中任何一項改動，本確認與原評估都失效，需重新確認。」 | 本 v0.4 改動 CR 正文，依「其中任何一項改動」的字面，正文改動落入該條款；patch、proposed.yml、commit `9703390518f25e162a9d2a7d17bd62d5b0bea120` 未變。最終由設計部本人判斷，維運不代判。 |
| 研發部 | `/workspace/rebuild/cr-007/impact/研發部-v0.2-確認.md`（對 v0.2 的書面確認；檔案 sha256 `074f8ec9b9f05b956a697a3a2c039f292da803071c94f7917b68c311a7a647a0`） | CR-007 **v0.2** 正文 `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.2.md`，sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`（該檔第 8 行） | `/workspace/rebuild/cr-007/SHA256SUMS`（v0.2）sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`（該檔第 9 行） | 第 88 行：「研發部確認：在綁定本 v0.2 正文 `487eaebd…7121` 與 SHA256SUMS `a7657401…8b25`、且擬議 commit／patch 未變、基準 main 仍為 `00fedc2d` 的前提下，前一份評估的結論全部維持。§4「實作」列與研發部.md 建議文字逐字一致。請維運部將本確認的路徑與 sha256 引入 CR v0.3；若後續再改技術內容（例如拆出 README、拿掉 GOTOOLCHAIN 或斷言、或改採其他 go.mod 寫法），研發部會再確認。」 | 本 v0.4 未改擬議 commit／patch／`ci-devsecops.proposed.yml`／`go.mod.proposed`，基準 main 仍為 `00fedc2d`；所改為 CR 文件新增對照表與版本紀錄。是否構成第 88 行所稱「再改技術內容」，由研發部本人判斷，維運不代判。審查部並裁示：此點須由研發部本人出具書面說明。 |
| 品保部 | `/workspace/rebuild/cr-007-qa/品保部.md`（正式檔，檔頭仍標 v0.1；檔案 sha256 `7bc05b0b2d266be6bbea7dd7cbf52623c387a805e696f52fb63b5c68e960f81d`） | CR-007 **v0.1** 正文 `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.1.md`，sha256 `2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de`（該檔第 16～17 行） | 同目錄 SHA256SUMS sha256 `a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`（該檔第 18 行；指當時維運目錄 SUMS） | 第 21 行：「- 本評估只適用於上述版本；CR-007 或附件 sha256 改變時須重新確認。」 | 本 v0.4 正文與新 SUMS 的 sha256 均不同於該書面所綁的 v0.1 正文與當時 SUMS，依「CR-007 或附件 sha256 改變時」的字面落入。最終由品保部本人判斷，維運不代判。另註：CR v0.3 §4.1 與審查部複審 #01 S9 記載品保本人曾對 v0.2 出具複核放行，但該放行不在本任務指定的正式檔 `/workspace/rebuild/cr-007-qa/品保部.md` 內；本表以正式檔為準，不把聊天轉述當成書面正文。 |
| 安全部（12 號書面） | `docs/06-security/evidence/cr-007-review-v0.2/12-security-written-confirmation-CR-007-v0.2.md`（相對 repo 根；本機 `/workspace/projects/short-url/docs/06-security/evidence/cr-007-review-v0.2/12-security-written-confirmation-CR-007-v0.2.md`；檔案 sha256 `2c8fe9993ce1694898d51030b4bc74eb6c8ed2c5d05ee6dec502c9d2413d6bf3`） | CR-007 **v0.2** 正文 `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.2.md`，sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`（該檔第 12 行） | 維運目錄 SHA256SUMS `/workspace/rebuild/cr-007/SHA256SUMS` sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`（該檔第 13 行；當時 74 列、64 筆校驗） | 第 27 行：「若 CR v0.2 正文、維運目錄 SHA256SUMS、patch、`ci-devsecops.proposed.yml`、`go.mod.proposed`、或 commit `9703390518f25e162a9d2a7d17bd62d5b0bea120` **任一改變**，本書面即失效，須重新出具。」第 80 行再述：「本書面只綁定檔頭所列 CR v0.2 正文、維運目錄 SHA256SUMS、patch、proposed.yml、go.mod.proposed 與 commit。任一改變即失效，須重新出具。推送、開 PR、合併、推金絲雀分支仍須使用者本人核准；轉述不得取代。」（第 25、76 行另就尚未存在的 PR head 寫「head 一變即作廢」，對象是 S2 合併前確認，不是本 CR 正文。） | 本 v0.4 改動 CR 正文，且目錄 SHA256SUMS 將隨新檔更新，依「任一改變」的字面，正文與 SUMS 兩項落入；patch、`ci-devsecops.proposed.yml`、`go.mod.proposed`、commit 未變。最終由安全部本人判斷，維運不代判。 |
| 安全部（39 號現行檔） | `docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`（相對 repo 根；依 D-25 檔名仍帶 -v0.1，內容為 v0.3；本機 `/workspace/projects/short-url/docs/06-security/39-cr-007-go-1274-toolchain-security-opinion-v0.1.md`；檔案 sha256 `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`。本目錄唯讀複本 `39-cr-007-go-1274-toolchain-security-opinion-v0.3.md` 與來源位元組相同） | CR-007 **v0.2** 正文 `CR-007-ci-go-1.27.4-v0.2.md` sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`（檔頭第 8 行；第 19、222 行再述） | 維運目錄 SHA256SUMS sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`（檔頭第 8 行；第 19、222 行再述） | 該書面**未載明**「CR 正文或 SUMS sha256 改變即失效」的句式。現檔可核對的相關文句：（1）第 8 行檔頭綁定 CR-007 **v0.2** 正文與上列 SUMS，並寫「head 一變，與該 head 有關的 CI 結論即須重核」（此 head 在同句指 PR #37 head `80bac18a9ce721cc6303194bbbd0e7a3b90adebe`，不是 CR 正文）；（2）第 148 行：「合併前仍須對實際 PR head 依 S2 出具書面確認（head 一變即作廢）。」；（3）第 185 行：「合併前（綁定當時 PR head 與 run，head 變動即作廢）：」；（4）第 222 行：「本 v0.3 確認：因本體未變，§10 第 1～11 項對 CR-007 v0.2（正文 sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`，目錄 SUMS `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`）仍成立。……合併前仍須對實際 PR head 依 S2／§9 出具書面確認；head 一變即作廢。」；（5）第 19、206、226 行將結論寫成針對 CR-007 v0.2，並以本體（patch／proposed.yml／go.mod.proposed／commit）未變作為「對 v0.2 仍成立」的前提。 | 本 v0.4 未改本體檔與 commit，但 CR 正文與目錄 SUMS 的 sha256 將不同於該檔所綁的 v0.2。因該書面未用「正文或 SUMS 改變即失效」的句式，是否因綁定對象變更而須改版或重出，由安全部本人判斷，維運不代判、不編造條款。第 8、148、185、222 行「head 一變即作廢／須重核」的字面對象是 PR head，本 v0.4 未涉及 PR head。 |


## 5. 驗證

### 5.1 CI log 判準 L1～L8（PR 最新 head 的 run 與合併後 main push run **都要成立**）

**比較基準**：PR merge-base 那個 main commit 的 push run。目前 merge-base 預期為 `00fedc2d`，其 push run 41777183872（event=push，conclusion=success，完成 2026-11-04 13:08:38（UTC+8））四項皆 success。該 run 完成於漏洞公告（2026-11-10／11）之前，**不得**當 L6 的「變更前」。變更後 L6 仍以「無 GO-2026-6859、`No vulnerabilities found.`」為準；L6「變更前」對照改用 PR #37 run 44481880764 的 sca-govulncheck（1 個漏洞／0／0、exit 3，見下 L6）。

L5 Files／Lines 基準：維運於 2026-11-19 以已登入帳號 `gh run view 41777183872 -R 444112029012/short-url --log` 取到該 run 的 sast-gosec「Run gosec」Summary，為 **Files 57／Lines 7485／Nosec 0／Issues 0**（證據 `evidence-v0.2/02-run-41777183872.log` 與 extract）。此為記錄用基準；L5 的 Issues／Nosec／exit 0 仍為硬條件。

L7 基準：同 run 的 `go-test-json` artifact **已過期**（`gh api …/runs/41777183872/artifacts` 的 `total_count=0`，維運 2026-11-19 再查仍為 0）。pass 數基準改以品保本機全新 clone 重跑為準：**181 pass／0 fail／0 skip**，名稱集合指紋 `fbf1bb17…8b59`，CT 14、ENG-011 PASS（品保部.md §1 第 3、5 項）。本機 181 **不能代替**日後 PR 的 CI artifact；品保在 run 完成當天下載存證（artifact 約 14 天到期）。

**推送前若 main 已前進，必須自當時 merge-base 的 main run 再取一次 L5／L7 基準**（審查部 S3）。不得用本機測試數代替當時 CI artifact（L7 本次因 artifact 過期為已標明的例外）。

| # | 範圍 | 判準（變更後必須成立） |
|---|---|---|
| L1 | sast-gosec、sca-govulncheck、unit-test 三個 job | 各 job 都有 `Setup go version spec 1.27.4`、`go version go1.27.4 linux/amd64`、`GOVERSION='go1.27.4'`、`GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'`。任一 job 的 log 以 `grep -E 'go1\.27\.3\|go-1\.27\.3\|spec 1\.27\.3\|/go/1\.27\.3/'` 命中即不通過（沿用 QA-S5 縮小字樣，避免歷史註解「由 CR-006 的 1.27.3」或 docs 證據誤中）。三個 Go job 的 setup-go 步驟環境輸出**必須**是 `GOTOOLCHAIN='local'`（基準 run 41777183872 為 `'auto'`；任一 job 仍為 `'auto'` 或不為 `'local'` 即不通過）。此項為判定，與 L8、品保 QA-CR007-16(b) 對齊（品保 M2） |
| L2 | 同上三個 job | 快取 key 以前綴 **`setup-go-Linux-x64-ubuntu24-go-1.27.4-`** 開頭；雜湊段在 go.sum 不變時預期仍為 `fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`（品保 M1：v0.1 所寫 `cf6b0d42…a025` 是 chi 升版前舊 go.sum 的值，沿自 CR-006，已更正；維運以 `sha256(sha256(go.sum))` 自算，並與 run 41777183872 log 逐字相符）。命中或未命中**只記錄，不作判定**。若 runner image 使 `ubuntu24` 段不同，記錄並轉品保 |
| L3 | 同上三個 job 的**完整 log** | `grep -cE 'switching to go\|downloading go1\.'` 每個 job 都是 **0**（涵蓋斷言、install、vet、test 等所有步驟） |
| L4 | sast-gosec「Verify gosec module hash (CR-002)」 | `mod	github.com/securego/gosec/v2	v2.30.0	h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=` 與 `gosec h1 OK` 皆在。h1 不證明建置用 Go 版本 |
| L5 | sast-gosec「Run gosec」 | 命令列仍為 `"$(go env GOPATH)/bin/gosec" -fmt=text -no-fail=false -severity=high -tests ./...`；**Issues 0、Nosec 0、exit 0 為硬條件**；Files／Lines 必須與 merge-base 基準相同（本 CR 不改 `.go` 檔）；目前基準為 run 41777183872 的 **57／7485**（維運已自該 run log 取證，見 `evidence-v0.2/02-run-41777183872-extract.txt`）。若 PR #37 先於本 CR 進 main 或 main 前進，須改取當時 merge-base 的 main run（`-tests` 會掃測試檔，Files／Lines 可能變）。任何差異記錄並轉安全部 |
| L6 | **只看** sca-govulncheck「Run govulncheck」步驟的 log，**不是** dependency-review | `grep -c 'No vulnerabilities found\.'` ＝ **1**（出現一次）；`grep -c 'This scan also found'` ＝ **0**（**不加 `^` 錨點**，沿用 QA-M10）；exit 0；同 job L1 為 go1.27.4。不得出現 GO-2026-6859。出現其他漏洞項目時 L6 不通過，轉安全部依 03 號 §3 裁定，不得為了讓本 CR 過而放寬。L6「變更前」對照用 PR #37 的 run 44481880764 sca-govulncheck job 135415843027（Symbol 1／package 0／module 0，僅 GO-2026-6859，exit 3；證據 `evidence-v0.2/03-pr37-44481880764-sca-govulncheck.log`）。**不得以 main 的 run 41777183872 當「變更前」**（早於公告，綠燈過時）。預期變更後由「1／0／0」變「0／0／0」；除 GO-2026-6859 消失以外的任何差異都記錄並轉安全部。PR 上 dependency-review 不得有 Critical，但**不**用它代替本項 |
| L7 | unit-test | 同 job L1 為 `go1.27.4`；artifact `go-test-json`：**0 fail、0 skip，pass 數＝基準 181**（含子測試；名稱集合指紋 `fbf1bb17…8b59`）。因 run 41777183872 的 artifact 已過期，此 181 以品保本機重跑為準（品保 S1／品保部.md §1 第 5 項）；PR 與合併後的兩個 run 仍須下載 CI artifact 核對，不得用本機數代替當次 CI。若 main 期間有新測試，以當時 merge-base 為準並重取。TestCT_* 須 pass **14**、0 fail；`--- PASS: TestENG011_PerSourceIsolationByPeerAddress` 須存在；指令仍含 `-race` |
| L8 | 同上三個 job（本 CR 新增，SCR-053 斷言） | 各 job 皆有步驟名稱「Assert Go toolchain is go1.27.4 (SCR-053)」，位於 setup-go 之後，結果 success；該步驟 log 有 `go env GOVERSION=go1.27.4`。另：三個 Go job 的 setup-go 步驟環境輸出必須是 `GOTOOLCHAIN='local'`（與 L1、QA-CR007-16(b) 對齊；基準為 `'auto'`）。secrets-gitleaks **沒有**此斷言步驟。L8 與 L1、L3 合併判讀，不能互相取代。**待 PR 實測**，本機未跑過此 CI 步驟（維持安全部 (a)） |

**L1 與 L3 必須合併判讀**（沿用 QA-S6）：L3 偵測有訊息的切換；無訊息切換由 L1 的 GOROOT／`go version` 捕捉。兩者任一不符即不通過。L8 是把「執行中的 Go 必須是 go1.27.4」寫成 CI 步驟，並與 L1 一併判定 `GOTOOLCHAIN='local'` 已生效；不能取代 L1＋L3。

### 5.2 合併前置：安全部書面確認（39 號 S2、§9）

提出者是維運部，不由維運自己驗自己。維運提供 PR head 與 CI 取證（L1～L8）；安全部依 39 號 §9 對**同一 head** 出具書面確認（head 一變即重做）；建議沿用 CR-006 的職責分離，由品保核對證據。獨立重跑的細步以安全部為準，維運不預先代替 39 號增列 M5 編號。

### 5.3 本機實測（僅供參考；不能代替 PR CI，尤其不能代替 L8）

環境：box linux/amd64；使用安全部已解壓工具鏈的**唯讀**二進位 `/workspace/sec-go1274/toolchains/go1.27.4/go/bin/go`（`go version go1.27.4 linux/amd64`）。維運本次**未**自行重新下載 tarball 做 sha256 核對；官方值引用安全部證據 `10-go1.27.4-tarball-sha256.txt`：`7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840`（與 `go.dev/dl/?mode=json` 相符，安全部已核對）。`GOTOOLCHAIN=local`、`GOFLAGS=` 空、`GOPROXY=https://proxy.golang.org,direct`、`GOSUMDB=sum.golang.org`；暫存 GOPATH／GOCACHE 在 `/tmp/cr007/`，未寫入 `/workspace/sec-go1274/` 或 `/workspace/tools`。對象：工作樹 `/workspace/ops-cr007` 於本 CR 變更後（最終 commit `97033905` 的 go.mod 已是 `go 1.27.4`；測試執行時工作樹已含該 go.mod）。時間：2026-11-19 16:06:26～16:09:18（UTC+8）。證據：`evidence-local/`。

| # | 驗證 | 結果 |
|---|---|---|
| V1 | `go version`／`go env GOVERSION GOTOOLCHAIN` | `go version go1.27.4 linux/amd64`；`go1.27.4`、`local` |
| V2 | go.mod 無 toolchain；`go mod tidy` | 無 toolchain 行；go.mod 與 go.sum 均不變 |
| V3 | `go build ./...` | exit 0、無輸出 |
| V4 | `go build -o … ./cmd/shorturl` | exit 0；`go version -m` 第一行 `go1.27.4` |
| V5 | `go vet ./...` | exit 0 |
| V6 | `go test -race ./...` | exit 0；本機 json 統計 **pass=181、fail=0、skip=0**；TestCT_*＝14；`TestENG011_PerSourceIsolationByPeerAddress`＝PASS |
| V7 | `go install golang.org/x/vuln/cmd/govulncheck@v1.8.0` 後 `govulncheck ./...` | 安裝 exit 0；default **exit 0**，輸出恰好一行 `No vulnerabilities found.` |
| V8 | CI 斷言步驟／Actions 上的 `GOTOOLCHAIN=local` | **未執行。待 PR 實測。** |

安全部證據中 `scans/main-00fedc2d-go1.27.4-build/go-build.exit` 為 1，原因是 `go: cannot write multiple packages to non-directory /tmp/shorturl-go1274`（命令用法問題），同目錄 `go-build-all.exit`、`go-vet.exit`、`go-test-race.exit` 皆為 0。維運不把它寫成編譯失敗。

## 6. 風險評估

範圍與 §1.3／§1.4、研發部建議一致：本體同一 commit 包含 go.mod、workflow（第 6 行註解、三處 go-version、job 層級 `GOTOOLCHAIN: local`、SCR-053 斷言）以及兩個 README 釘版句。下列風險表未改技術範圍。

| # | 風險 | 可能性／影響 | 緩解 |
|---|---|---|---|
| R1 | setup-go 快取 key 改含 1.27.4，可能未命中，job 變久 | 高／低 | L2 只記錄；不改 cache 設定 |
| R2 | 若 go.mod 與三處 setup-go 或 GOTOOLCHAIN 漏改，仍可能切換工具鏈 | 低／中 | 同一 commit（S1）；L3＋L8；job 層級 `GOTOOLCHAIN: local`（S9） |
| R3 | main 前進時 PR 須 update，head 變動後四綠與安全部確認要重做 | 中／低 | §9.4 ⑥ 停止條件；同步用一般 merge（D-10），不 rebase、不改寫、不 force push |
| R4 | 新工具鏈改變 gosec 分析行為 | 低／中 | L5；合併後 7 日內 G404 金絲雀（S4），**推分支前須使用者在維運部聊天室核准並綁定 SHA** |
| R5 | Go 發行檔來源：setup-go 不驗 sha256 | 低／中 | 既有風險；L1／L8 確認版本 |
| R6 | 本機仍用 Go 1.27.3＋local 會失敗（明確紅燈，不會假綠） | 中／低 | 合併前通知；`env-go1274.sh` 草稿；保留 `env-go1273.sh` 供回滾 |
| R7 | govulncheck DB 更新帶出 GO-2026-6859 以外的項目 | 低／中 | L6 不通過，轉安全部依門檻裁定，不放寬 |
| R8 | CI 斷言步驟尚未實跑，可能有縮排或步驟順序問題 | 中／中 | 誠實標「待 PR 實測」（L8）；失敗則修補後仍須單一 commit 範圍內處理，並重新取核准（若 SHA 變了） |
| R9 | 合併方式可能為 bypass（與 CR-006 R10 同型） | 高（若發生）／低（RR-011／D-17 已有前例） | D-09 人工核對 head；是否接受由審查部／使用者判定 |
| R10 | 政策「Medium 追蹤」與 workflow「有發現即紅」的落差 | —／資訊 | 39 號 §6.3：本次不改門檻，轉綠後另案對齊 |

## 7. 回滾方式

- 觸發：PR 或合併後任一 required check 因 1.27.4 或 GOTOOLCHAIN／斷言失敗，且無法在期限內處理，或安全部判定不可接受。
- 做法：開標 `CR-007 回滾` 的 revert PR（`git revert` 該 CR 的本體 commit，或合併後對 merge／本體 commit 的 revert），把下列檔在**同一個 commit**還原，且 **GOTOOLCHAIN 與斷言一併回滾**（39 號 S7）：
  - `.github/workflows/ci-devsecops.yml` 回到 sha256 **`06833a314722d4bc7b436533a6268b2be29d5c56d028eeb1bfd20f9151def245`**
  - `go.mod` 回到 sha256 **`3a33db764b6316b1e7a8475cd10397a83aa4f2c2c17e698cbadd604ef9d4fe25`**（`go 1.27.3`）
  - 若 README 已隨本體合併：README.md 回到 `e374f10ecf08fcf498111fc77f8e5f77be67e8c5f272fb4c419e8220c94e8e87`；README.en.md 回到 `8fa33a8600db9286d12e0201cbeb9e04b88351b33afd1aa084fe2d6053302ded`
- 回滾 PR 同樣要四綠，走 D-08／D-09；推送須使用者在維運部聊天室核准並綁定 SHA。
- 本機：改用 `/workspace/tools/env-go1273.sh`。
- 回滾後安全部 7 日內重訂期限（S7）。
- **禁止**：改 `1.27.x`／`stable`／`check-latest: true`、用 GOTOOLCHAIN 繞過、放寬門檻、`continue-on-error`、移除 required check、加 `-exclude`／`#nosec`、無核准單先合併。

## 8. 附件／參考

`/workspace/rebuild/cr-007/`（完整 sha256 見同目錄 `SHA256SUMS`）：

| 檔案 | 內容 |
|---|---|
| CR-007-ci-go-1.27.4-v0.4.md | 本檔（完整 sha256 見同目錄 `SHA256SUMS`） |
| CR-007-ci-go-1.27.4-v0.3.md | v0.3 原檔（未覆蓋；sha256 `88a5e7c44dda1edad8d69a6d660f56f509759b52e7bf6537940c7dde821c27e1`） |
| CR-007-ci-go-1.27.4-v0.3.bak.md | v0.3 備份（與原檔位元組相同，sha256 同上） |
| CR-007-ci-go-1.27.4-v0.3-to-v0.4.diff | v0.3→v0.4 完整 diff（sha256 見 `SHA256SUMS`） |
| CR-007-ci-go-1.27.4-v0.2.md | v0.2 原檔（未改；sha256 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`） |
| CR-007-ci-go-1.27.4-v0.2.bak.md | v0.2 正文備份（與原檔位元組相同，sha256 同上，未被覆蓋） |
| CR-007-ci-go-1.27.4-v0.2-to-v0.3.diff | v0.2→v0.3 真實差異（sha256 `673ca0db6dc8de21f7507867711bbe0fecf7d3be4c0ac7e611193e22551c6e68`） |
| CR-007-ci-go-1.27.4-v0.1.md | v0.1 原檔（未改；sha256 `2e367133b3ec0544cca3efad192eb25af785899db3808c9d2d7f8b6acb20f2de`） |
| CR-007-ci-go-1.27.4-v0.1.bak.md | v0.1 備份（與原檔位元組相同，sha256 同上） |
| CR-007-ci-go-1.27.4-v0.1-to-v0.2.diff | v0.1→v0.2 完整 diff（sha256 `977f9d80e1d864ad6bb77244a8f85fd764898ae7474b52d131dabb5288311e03`） |
| CR-007-ci-go-1.27.4.patch | 擬議 patch（對 main `00fedc2d`） |
| ci-devsecops.proposed.yml | 套用後 workflow |
| ci-devsecops.main-00fedc2d.yml | main 原文（回滾值） |
| go.mod.proposed／go.mod.main-00fedc2d | 擬議與原文 go.mod |
| 01-ci-pipeline-v0.2.6.md | §2.1 新增 CR-007 列的草稿（不改 repo 原檔；底本為 origin/main v0.2.5，與 `/workspace/rebuild/pr33-fixes/01-ci-pipeline-v0.2.md` 位元組相同，sha256 `e57461c64b6f4e344f267ac8272ee35bf0f3c581ca5169d53f5479f316a7df4d`。選 main 是因為它已是現行入庫版本） |
| 01-ci-pipeline-v0.2.5-base.md | 01-ci-pipeline v0.2.5 底本（sha256 `e57461c64b6f4e344f267ac8272ee35bf0f3c581ca5169d53f5479f316a7df4d`，與上一列所引底本相同） |
| env-go1274.sh | 本機環境草稿（不寫入 `/workspace/tools`） |
| 39-cr-007-go-1274-toolchain-security-opinion-v0.1.md | 安全部 39 號 **v0.1** 唯讀複本（sha256 `94fd2f88f98667d1cf725431172f8baf12cd36eea83da84e1613fb603f18d579`，與 v0.1 快照相同） |
| 39-cr-007-go-1274-toolchain-security-opinion-v0.2.md | 安全部 39 號 **v0.2** 唯讀複本（sha256 `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e`，與 v0.2 快照相同；**該版綁 CR v0.1，不是現行檔**） |
| 39-cr-007-go-1274-toolchain-security-opinion-v0.3.md | 安全部 39 號現行檔（內容 **v0.3**）唯讀複本（sha256 `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a`，與 `docs/06-security/` 現行檔位元組相同；已綁 CR v0.2） |
| SHA256SUMS.v0.3 | v0.3 的 SHA256SUMS 備份（sha256 `3df57bc6a7d14cf23beb21ccfc092010f3a438032745063da8c12e14e0548084`，已被現行 SHA256SUMS 取代） |
| SHA256SUMS.v0.2 | v0.2 的 SHA256SUMS 備份（sha256 `a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`，已被現行 SHA256SUMS 取代） |
| SHA256SUMS.v0.1 | v0.1 的 SHA256SUMS 備份（sha256 `a31ada443591d914f10032f6092b686905c38d5ce34ddf9fa9b460665b6f20e6`） |
| commit-97033905.show.txt | 擬議 commit `97033905` 的本機 `git show` 摘錄 |
| commit-sha.txt | 擬議 commit 完整 SHA |
| file-hashes.txt | 本機檔案雜湊摘錄（v0.1 既有） |
| evidence-local/ | 本機 V1～V7（v0.1 既有，未改） |
| evidence-v0.2/ | v0.2 新增：官方 tarball 核對、run 41777183872 全 log、PR #37 sca log、快取雜湊計算、39 號 v0.2 定位 |
| evidence-canary-g404-sample/ | G404 本機樣本（`internal/cr007canary/canary.go` sha256 `85a5477ceda79813088f1470727f4d1ff2fce241bc145a689892f8d4779126a4`）；未建分支、未推送 |
| modinfo/ | proxy.golang.org 取回的 gosec／vuln go.mod |
| obsolete/ | 作廢的舊 patch／proposed（無 job 層級 env、或 workflow 層級 env） |
| patch-validation.txt | `git apply --check` |

引用（origin/main，除非另註）：

| 檔案 | sha256 | 備註 |
|---|---|---|
| 06-security/39-… 現行檔（內容 v0.3；本機，非 origin/main） | `35766d4afc3f9d16535b68176ceb4ad44b04eeeb04cc5b58b1d7e517a75b740a` | 見開頭；blob `86b5f24c…`；已綁 CR v0.2 |
| 06-security/39-… v0.2 快照（本機；綁 CR v0.1） | `03ec986f4cab377a90b83fa7114624d03702485177568e8299cb29d456474f9e` | blob `d553c6e2…` |
| 06-security/39-… v0.1 快照（本機） | `94fd2f88f98667d1cf725431172f8baf12cd36eea83da84e1613fb603f18d579` | blob `40542325…` |
| 06-security/evidence/cr-007-review/SHA256SUMS | `b15d78d4d12235d380e611a2718d1074a951375923e4a2638336cc598a399bf5` | 66 列，`-c` 全 OK |
| 06-security/evidence/cr-007-review-v0.2/12-security-written-confirmation-CR-007-v0.2.md | `2c8fe9993ce1694898d51030b4bc74eb6c8ed2c5d05ee6dec502c9d2413d6bf3` | 安全部對 CR v0.2 的書面（R2 (c)） |
| 06-security/evidence/cr-007-review-v0.2/SHA256SUMS | `ca4519488389c252546a18220931cecced55a511f840f04a918c9955efc5722b` | 原清單，`-c` 全 OK |
| 06-security/evidence/cr-007-review-v0.2/SHA256SUMS.addendum | `3c1d6f8c6134fce47585578882e0bd53db420ee9ea66c3b1fd8805e9db0a0ac5` | 增列 12 號 |
| 06-security/README.md（現行 v0.39，本機） | `fdf45c2cf55e3d1d2df50a04447f57a8e46febe45a1c3e0d7953cfbeed11bab0` | 維運未改 |
| review-CR007-v0.1-2026-11-19.md | `52f9f3722216a78beb0db366da5125e00e686e78e94e5e428a8ae62b15eb01ab` | 對 v0.1 退回；blob `b7842add…` |
| review-CR007-v0.2-recheck-01-2026-11-19.md | `ae633277767afac3bef5e10de1b1b97d8a4a3cf4989ae8dd56e3d22107007495` | 對 v0.2 退回（CR007-R2）；blob `4e34fbfb…` |
| 06-security/35-cr-006-…v0.1.md | `1000dd9f151f1c33f1c7a2e7b5a4480e093ea1eee1c136a2ff495311b583f38e` | SCR-053 原文第 31 行 |
| 06-security/13-…v0.1.md | `5f157eb2d895b1ea3e2bbb2a7962c0a798e120c1b20fd42d3ba5e5aadce492ac` | C8 第 115 行 |
| 06-security/03-ci-security-gates-v0.3.md | `8e953005347c5146d12fae6d2fb267b143642137128deaf595b3581e667d4640` | §2／§4／§5 |
| 09-cicd-env/01-ci-pipeline-v0.2.md | `e57461c64b6f4e344f267ac8272ee35bf0f3c581ca5169d53f5479f316a7df4d` | v0.2.5 |
| 07-testing/21-CR-006-qa-acceptance-v0.2.md | `45c33ef6ff5e5b5f7d409a2064ecfb76aa5f07b0a55a07ab65876fbfd8b83060` | QA-S12 |
| 06-security/evidence/go-2026-6859/SHA256SUMS | `6d7f5e354a79b388df2d2582ae03a0411aeb23bd22348e3a4794a2aecf9c919f` | 本機，非 origin/main |

---

## 9. 建議與核准

- 風險評估：見 §6。39 號判定風險等級低。
- 回滾方式：見 §7。
- 維運建議：**接受**（附 39 號 S1～S9）。理由：修 GO-2026-6859；恢復 required check 可綠的路徑；SCR-053 一併落地；門檻與 job 名不變。本機實測僅供參考；斷言步驟待 PR 實測。
- 核准者／日期／結論：待各部門出具綁 v0.4 的書面、並經審查部複審後，再送使用者拍板。安全部已依 39 號 v0.2 出具對 v0.1 草稿的書面；對 CR v0.2 另出具 12 號書面（並以現行檔內容 v0.3 同步），確認 §10 仍成立且接受 L1／L8 升為判定。各部門對 v0.2 的書面見 §4.1。**維運不宣稱各部門已確認本 v0.4**（見 §4.2、§4.3）。

### 9.1 安全部條件 S1～S9（引用 39 號**現行檔（內容 v0.3）** §8，第 152～160 行；此段行號與 v0.2 相同；v0.1 為第 151～159 行）與落實

引用原則：下面「條件」欄以 39 號**現行檔（內容 v0.3，sha256 `35766d4a…740a`）**為準（S2、S5 的文字相對 v0.1 的更新，在 v0.2 已寫入，現行檔此段行號與 v0.2 相同）；「本 CR 怎麼滿足」是維運對照。39 號 **v0.2**（`03ec986f…4f9e`）已完成對 CR **v0.1** 的 §10 核對，該版綁的不是 CR v0.2。對 CR v0.2 的 §10 確認與 L1／L8 判定，以 12 號與現行檔為準（見 §4.1）。

| 條件 | 本 CR 怎麼滿足 | 證據／位置 |
|---|---|---|
| **S1**（現行檔（內容 v0.3）第 152 行；與 v0.2 相同；v0.1 為第 151 行）：單一 commit（CR-007 本體；因 D-10 同步 main 而多出來的 merge commit 不計入「夾帶改動」）只處理 CR-007：`go.mod` 改 `go 1.27.4`、**不加** toolchain 行；`.github/workflows/ci-devsecops.yml` 三處 `go-version: "1.27.4"`，`check-latest: false` 與 setup-go action SHA 不變；三個 Go job 設 `GOTOOLCHAIN: local`（SCR-053）；檔頭註解改為現行 1.27.4。gosec 仍為 v2.30.0，h1 `h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=` 的比對步驟不改。禁止 `1.27.x`／`stable`。不夾帶門檻放寬、不改 job 名、不改 ruleset | 本機單一 commit `97033905` 含 go.mod、workflow（含三處 go-version、job 層級 env、斷言、檔頭註解），以及兩個 README 釘版句（§1.3）。QA-CR006-14／QA-S12 改寫為：merge-base→head **淨差異**為本 CR 所列檔且內容 sha256 相符；D-10 同步 main 的 merge 不計入夾帶，但 merge 不得帶入 main 以外的內容。初次推送仍為這一個 commit | `git show --stat 97033905`；proposed.yml／go.mod sha256；§1.1～1.6 |
| **S2**（現行檔（內容 v0.3）第 153 行；與 v0.2 相同；v0.1 為第 152 行）：PR 最新 head 的四項 required checks 都要綠。三個 Go job 的 log 須為 `go1.27.4`；`govulncheck` exit 0；不得出現把工具鏈切到非 1.27.4 的 `switching to go`／`downloading go1.`。三個 Go job 須在 setup-go 之後加入斷言步驟「Assert Go toolchain is go1.27.4 (SCR-053)」（位置與原文見 39 號現行檔（內容 v0.3）§8.1；與 v0.2 相同）。執行中的 Go 必須是 go1.27.4，否則失敗。安全部對該 head 出具書面確認；head 一變就要重做。**此為安全部要求，維運草稿 v0.1 已採用，尚待 CI 實測（L8）。** | 判準 L1、L3、L6、L8；斷言步驟已寫入 proposed.yml，**待 PR 實測**（維持安全部 (a)）。書面確認與四綠為 §9.4 ⑦～⑨，起草時未執行 | §5.1、§1.1.1、§9.4 |
| **S3**（現行檔（內容 v0.3）第 154 行；與 v0.2 相同；v0.1 為第 153 行）：合併後 main push run 四項全綠，log 印出 `go1.27.4`，且 `GOTOOLCHAIN=local` 生效（沒有默默下載其他工具鏈） | §9.4 ⑫；L1、L3、L8 | 合併後取證 |
| **S4**（現行檔（內容 v0.3）第 155 行；與 v0.2 相同；v0.1 為第 154 行）：G404 金絲雀：比照 CR-006 S4／CR-005 K4（workflow_dispatch 或不合併的分支，樣本沿用既有金絲雀）。合併後 7 日內完成。**推金絲雀分支前須經使用者核准**（不得以本檔或轉述取代）。預期 `sast-gosec` 紅燈（G404 HIGH、Issues 1、exit 1），取 run 與 log 後刪除分支並留證 | 分支名 `canary/cr007-g404-red`。推送與金絲雀分支都須**使用者本人在維運部聊天室**核准，並綁定當時 SHA；SHA 一變再問一次。刪分支後，刪除時間與「`ls-remote` 確認不存在的時間」分開記載，不混為一談（可另附 GitHub 事件記錄） | §9.4 ⑬ |
| **S5**（現行檔（內容 v0.3）第 156 行；與 v0.2 相同；v0.1 為第 155 行）：**（v0.2 建議拆分，標為安全部建議，非政策改寫。）** v0.1 原文：S3、S4 完成後改 03 號 §2、同步 01-ci-pipeline §2.1、根目錄 README 釘版句一併改（時點「S4 之後」）。**建議：** README 釘版句可隨本體 commit（符合 S1 允許的附帶文件；v0.1 已納入）。03 號 §2 與 01-ci-pipeline §2.1 在 **S3**（main 四項綠燈且 log 為 go1.27.4）之後即可改，不必等 S4；若審查部／維運傾向仍等 S4，亦接受。 | README 同一 commit：安全部 39 號 v0.2（當時綁 CR v0.1）已書面接受；現行檔（內容 v0.3，綁 CR v0.2）與 12 號亦接受；審查部 S1 傾向接受。01-ci-pipeline v0.2.6 草稿已備；03／01 是否改採「S3 之後即可」列入 §9.5 待確認（企劃部評估 v0.2 對兩種時點均無異議，仍未定案），**v0.3 與本 v0.4 尚未把 ⑭ 改成已定案的新時點**。 | `01-ci-pipeline-v0.2.6.md`；§1.3、§9.5；39 號現行檔第 156 行 |
| **S6**（現行檔（內容 v0.3）第 157 行；與 v0.2 相同；v0.1 為第 156 行）：關閉 CR-006 留下的 S6：G5 部署清單改為「正式建置用的 Go 版本與 CI 相同（1.27.4）」，並附證據。不得繼續只寫 1.27.3 | 列入 G5 前工作，不放進本體 commit | §9.4 後續 |
| **S7**（現行檔（內容 v0.3）第 158 行；與 v0.2 相同；v0.1 為第 157 行）：若回滾：CI 與 go.mod 回到 1.27.3，GOTOOLCHAIN 相關改動一併回滾；安全部 7 日內重訂期限。禁止放寬門檻、關閉 required check、或無核准單先合併 | §7 已列回滾 sha256，含 GOTOOLCHAIN／斷言／README | §7 |
| **S8**（現行檔（內容 v0.3）第 159 行；與 v0.2 相同；v0.1 為第 158 行）：PR #37 等 CR-007 進 main 後再合。同步 main 用一般 merge，不 rebase（D-10；轉述第 2 項）。同步後須重取四綠；舊 run 44481880764 不得用於合併。若新 head 相對「main＋原測試改動」還有別的差異，須先送安全部重核 | 見 §9.1.1。同步後四個 check 要重綠，並請安全部與品保部重驗新 head | §9.1.1 |
| **S9**（現行檔（內容 v0.3）第 160 行；與 v0.2 相同；v0.1 為第 159 行）：SCR-053 須在 S2、S3 都證實 `GOTOOLCHAIN: local` 已生效後，才可在後續文件結案。不得只改註解、不設環境變數 | 三個 Go job 已設 job 層級 env，不是只改註解。結案時點在 S2、S3 取證之後 | §1.1、L1／L8 判定項（品保 M2） |

#### 9.1.1 PR #37 現況（唯讀 `gh pr view 37`，2026-11-19）

| 項目 | 值 |
|---|---|
| 狀態 | OPEN，非 draft；`mergeable=MERGEABLE`，`mergeStateStatus=BLOCKED`（required check 紅） |
| URL | https://github.com/444112029012/short-url/pull/37 |
| 標題 | test: 新增 UT-HR-405-ALLOW 驗證 405 Allow 標頭 (ENG-020) |
| base／head | base `main`＝`00fedc2d…`；head 分支 `test/ENG-020-405-allow-header`＝`80bac18a9ce721cc6303194bbbd0e7a3b90adebe`。目前 merge-base 已是現行 main，尚未因本 CR 而落後；本 CR 進 main 後即需同步 |
| 變更檔 | 只新增 `internal/httpapi/method_not_allowed_test.go`（+69） |
| 最新 CI | run 44481880764（2026-11-19 15:44:06～15:45:51，UTC+8）：secrets-gitleaks、sast-gosec、unit-test **SUCCESS**；**sca-govulncheck FAILURE**（job 135415843027） |
| 審查 | `reviewDecision=REVIEW_REQUIRED` |

待本 CR 進 main 後：PR #37 用**一般 merge** 同步（D-10：不 rebase、不改寫 commit、不 force push）。同步後四個 check 要重綠，並請安全部與品保部重驗**新 head**。run 44481880764 **不得**用於合併（S8）。

### 9.2 對 39 號 §10 檢查清單的核對結果（39 號**現行檔（內容 v0.3）**第 210～220 行；與 v0.2 相同；v0.1 為第 188～200 行）

安全部對 CR **v0.1** 的 §10 結果見 39 號 v0.2（sha256 `03ec986f…4f9e`，該版綁 CR v0.1）。對 CR **v0.2**，12 號書面與 39 號現行檔（內容 v0.3）確認 §10 第 1～11 項仍成立（見 §4）。下列「安全部結果」引自 12 號（與 39 號 v0.2 當時分項相同，不是維運代打勾）。11 號只是佐證。本機驗證不能代替 CI。

| # | 39 號檢查項 | 維運對照 | 安全部結果（12 號確認對 CR v0.2 仍成立；與 39 號 v0.2 對 v0.1 的分項相同） |
|---|---|---|---|
| 1 | 草稿使用編號 CR-007；類型為標準變更 | 是；§檔頭與類型列 | **PASS** |
| 2 | 擬議 go.mod 僅將 `go` 行改為 `1.27.4`，無 toolchain 行，模組圖無夾帶升級 | 是；`go mod tidy` 後 go.sum 不變 | **PASS** |
| 3 | 擬議 workflow：三處 `go-version: "1.27.4"`；`check-latest: false`；setup-go SHA 未改；gosec 安裝與 h1 比對未改 | 是；§1.1 | **PASS** |
| 4 | 三個 Go job 皆設 `GOTOOLCHAIN: local`（或等價、且覆蓋相同範圍） | 是：job 層級，不是 workflow 層級；secrets-gitleaks 未設 | **PASS** |
| 5 | 是否補上 Go 版本斷言步驟；若有，失敗條件是否足夠（不是 go1.27.4 即失敗） | 已依安全部補充的 YAML 寫入；失敗條件為 `go env GOVERSION` 不等於 `go1.27.4`。**待 PR 實測** | **PASS**（設計與本機模擬）；**待實測**（CI／L8） |
| 6 | 未放寬 §4 門檻、未改 job 名、未把 required check 改為可略過、未改 ruleset | 是；本機未改 ruleset | **PASS**（就本機 commit／草稿而言） |
| 7 | 範圍符合 S1；同一 commit 包含 go.mod 與三處 setup-go（及 GOTOOLCHAIN） | 本機 commit `97033905` 符合；另含兩個 README（§1.3） | **PASS**（附說明：4 檔含兩份 README 第 16 行，符合 S1 允許的附帶文件） |
| 8 | 回滾說明清楚（含 GOTOOLCHAIN） | §7 | **PASS** |
| 9 | G404 金絲雀計畫符合 S4（含「推分支前須使用者核准」） | §9.4 ⑬（v0.2 已補樣本路徑與 sha256，v0.3 與本 v0.4 維持） | **PASS**（12 號：v0.2 已補樣本路徑與 sha256；分支尚未建立） |
| 10 | 文件影響清單含 03 號、01-ci-pipeline、根目錄 README、G5 清單（S5／S6），且不改寫歷史 evidence | 已列；01 草稿已備；未改歷史 evidence、未改 06-security 原檔 | **PASS**（附建議：README 時點見 S5） |
| 11 | 安全部對擬議檔做 `sha256sum` 核對，並把草稿 SHA256SUMS 寫入後續確認檔 | v0.1 目錄 SHA256SUMS `a31ada44…20e6` 已由 39 號 v0.2 核對全部 OK。v0.2 目錄 SUMS `a7657401…8b25` 已由 12 號核對 64 筆全部 OK（本 v0.4 另有新 SUMS，備份為 SHA256SUMS.v0.3；v0.3 當時 SUMS 備份為 SHA256SUMS.v0.2） | **PASS**（12 號：對 v0.2 正文與更新後 SUMS 再自算，與宣稱相符；本體檔雜湊與 v0.1 相同） |

### 9.3 驗收條件

以品保部 `/workspace/rebuild/cr-007-qa/品保部.md`（sha256 `7bc05b0b2d266be6bbea7dd7cbf52623c387a805e696f52fb63b5c68e960f81d`）**§2** 為準，並對照 39 號 v0.2 §9 與本 CR 的 L1～L8。下列 QA-CR007-1～17 與共通規則為逐字引入（品保 S4）。

39 號 §9 第 4 項（`go version -m`）：repo 的 CI 沒有 build 步驟，**CI 不適用**（品保建議 S3、QA-CR007-10 已寫）。若安全部另做本機建置，品保只核對其輸出為 go1.27.4。

共通規則（與 QA-CR006 相同）：每一條都要在 **PR 最新 head 的 run** 與 **合併後 main push run** 各取證一次（下稱「兩個 run」）；head 一變就重取（D-10）。本機結果不得替代 CI 結果。PR 的 `go-test-json` artifact 約 14 天到期，**品保在 run 完成當天下載並存證**（本次 §1 第 3 項就是因為過期而無法取得）。

| ID | 對應 | 條件 | 證據 | 通過標準 |
|---|---|---|---|---|
| QA-CR007-1 | L1 | 三個有 setup-go 的 job（sast-gosec、sca-govulncheck、unit-test）都跑在 Go 1.27.4 | 兩個 run 三個 job 的 log 片段 | 每個 job 都有 `Setup go version spec 1.27.4`、`go version go1.27.4 linux/amd64`、`GOVERSION='go1.27.4'`、`GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'`；任一 job 的 log 以 `grep -E 'go1\.27\.3\|go-1\.27\.3\|spec 1\.27\.3\|/go/1\.27\.3/'` 命中即不通過（負向對照：基準 run 每個 job 命中 12，`01`～`03`）。與 QA-CR007-3 合併判讀 |
| QA-CR007-2 | L2 | 快取 key 改為 1.27.4 且 go.sum 雜湊不變 | 三個 job 的 `Cache hit for:`／`Cache is not found`／`Cache saved with key:` 行 | key 為 `setup-go-Linux-x64-ubuntu24-go-1.27.4-fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`；命中或未命中**只記錄，不作判定**；若 `ubuntu24` 段不同（runner image 換版），記錄並轉品保，不判不通過 |
| QA-CR007-3 | L3 | 沒有工具鏈自動切換或下載 | 兩個 run 三個 job **全 log** 以 `grep -cE 'switching to go\|downloading go1\.'` 計數 | 每個 job 都是 **0**（基準亦為 0） |
| QA-CR007-4 | L4 | gosec 原始碼仍是 v2.30.0 | sast-gosec「Verify gosec module hash (CR-002)」步驟 | `mod	github.com/securego/gosec/v2	v2.30.0	h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=` 與 `gosec h1 OK` 皆在；**不以 `gosec -version` 為證**，也**不以 h1 證明建置用的 Go 版本** |
| QA-CR007-5 | L5 | gosec 指令與發現前後對照 | 變更前（merge-base main run）與變更後（兩個 run）的命令列與 Summary 並列 | 命令列仍為 `"$(go env GOPATH)/bin/gosec" -fmt=text -no-fail=false -severity=high -tests ./...`；**Issues 0、Nosec 0、exit 0**；Files／Lines 與基準相同（`00fedc2d` 為 **57／7485**，見 §1 第 2 項）。**任何差異（增或減）都記錄並轉安全部判定**。注意：`-tests` 會掃測試檔，若 PR #37 先於本 CR 進 main，基準會變（Files 58、Lines 增加），須改取當時 merge-base 的 main run |
| QA-CR007-6 | NFR-004 | 四個必要檢查全綠，名稱不變 | `gh pr checks <PR>`、`gh run view <run> --json jobs`（兩個 run） | secrets-gitleaks、sast-gosec、sca-govulncheck、unit-test 四項 success；名稱與 ruleset 24629805 的 required contexts 完全相同；不得有 `continue-on-error` 或新增 skip |
| QA-CR007-7 | L7 | 全部單元測試（含 -race）結果不變 | 兩個 run 的 artifact `go-test-json`（`gh run download -n go-test-json`），以 `jq` 統計；unit-test log 的 ENG-011 步驟 | 0 fail、0 skip；pass 數＝基準 **181**（含子測試；§1 第 5 項，名稱集合指紋 `fbf1bb17…8b59`；若 main 期間有新測試，以當時 merge-base 為準並重取）；`--- PASS: TestENG011_PerSourceIsolationByPeerAddress` 存在；CI 指令仍含 `-race`；測試名稱集合與基準相同 |
| QA-CR007-8 | L7 | 14 個 CT 測試全過 | 同上 artifact 以 `jq` 篩 `^TestCT` 的 pass 事件 | TestCT_* pass **14**，0 fail |
| QA-CR007-9 | — | 覆蓋率不低於現值 | CI 不產生覆蓋率，由品保在 PR head 與 merge commit 以 Go 1.27.4、`GOTOOLCHAIN=local` 實跑 `go test ./... -count=1 -coverpkg=./... -coverprofile=cov.out && go tool cover -func=cov.out \| tail -1` | 合計 ≥ **80.9%**（同一算法，不得拿不加 `-coverpkg` 的值比較）；各套件值並列 |
| QA-CR007-10 | L6＋39 號 §9 | govulncheck 不再報 GO-2026-6859 | (a) 兩個 run 的 sca-govulncheck「Run govulncheck」步驟 log；(b)(c) 安全部依 39 號 §9 對同一 head 的獨立重跑，品保核對其輸出與 exit code | (a) **只看該步驟**，不是 dependency-review：`grep -c 'No vulnerabilities found\.'` ＝ **1**；`grep -c 'This scan also found'` ＝ **0**（**不加 `^` 錨點**；CI log 每行前有 job 名稱與時間戳）；exit 0；同 job `GOVERSION='go1.27.4'`；**不得出現 GO-2026-6859**。出現其他漏洞項目即不通過，轉安全部依 03 號 §3 裁定，不得為了讓本 CR 過而放寬。PR 上 dependency-review 不得有 Critical，但不能代替本條。(b)(c) 無 GO-2026-6859、exit 0。39 號 §9 第 4 項（`go version -m`）：repo 的 CI 沒有 build 步驟，**CI 不適用**；若安全部另做本機建置，品保只核對其輸出為 go1.27.4 |
| QA-CR007-11 | L6 | SCA findings 前後對照 | 基準（§1 第 4 項，PR #37 的 run 44481880764 sca job）與兩個 run 的 govulncheck Symbol／package／module 三層計數並列；PR 上 dependency-review 結果 | 預期由「1／0／0」變「0／0／0」；**除 GO-2026-6859 消失以外的任何差異**都記錄並轉安全部。**不得以 main 的 run 41777183872 當「變更前」**：它早於公告（2026-11-11），綠燈是過時的 |
| QA-CR007-12 | SI-05 | go.mod、workflow 與 CR §1 一致 | PR head 與 merge commit 的 `go.mod`、workflow、README 兩檔；`git ls-tree -r --name-only` | go.mod 第 3 行 `go 1.27.4`、**無** `toolchain` 行；三處 `go-version: "1.27.4"`、`check-latest: false` 不變、setup-go SHA 為 `40f1582b2485089dde7abd97c1529aa768e1baff`；三個 Go job 的 job 層級 `env:` 有 `GOTOOLCHAIN: local`，secrets-gitleaks **沒有**；README 兩檔第 16 行改為 1.27.4（「Go 1.27.x」系列描述不變）；Dockerfile、`.go-version`：repo 無，如 PR 新增即屬範圍外，不通過；不得出現 `1.27.x`、`stable`、`check-latest: true` |
| QA-CR007-13 | NFR-004 | ruleset 未變 | 推送前與合併後各取一次 `gh api repos/444112029012/short-url/rulesets/{24629805,24629854} \| jq -S 'del(._links, .current_user_can_bypass)'`，與快照 A（`/workspace/rebuild/cr-006/impact/qa-evidence-acceptance/pre-push-ruleset-snapshot/ruleset-*.sorted.json`，**同樣先以該 jq 濾去 `_links`**）比對 | `cmp` 位元組相同（**含 updated_at**）。品保 2026-11-19 16:26 已驗現值與 A 相同（§1 第 6 項），推送前與合併後仍各再取一次 |
| QA-CR007-14 | S1 | diff 範圍與 CR 一致（單一 commit，**允許**後續一般 merge 同步） | `git diff --numstat <merge-base> <head>`；`git show --stat <commit>`；四檔 sha256；合併後 `git diff --numstat <merge^1> <merge>` | (i) 初次推送必須正好**一個** commit（擬議 `97033905`；若重做則綁新 SHA，回 CR §9.4 ⑤）。(ii) PR 最新 head 相對 merge-base 的**淨差異**只有 `.github/workflows/ci-devsecops.yml`（28／4）、`README.md`（1／1）、`README.en.md`（1／1）、`go.mod`（1／1），內容 sha256 分別為 `7d37e6d8…1775`、`0ee50f61…d0a9`、`e66f2b20…4e38`、`c2041f91…8c77`；go.sum 不變（`3965f876…8b20`）。(iii) 因 D-10 同步 main 而多出的 **merge commit 不算夾帶**，但其內容只能來自 main，不得帶入 main 以外的內容（品保以 `git diff` 比對 merge 前後與 main 核對）。(iv) 若 main 前進導致基準 workflow／go.mod／README 不再是 `06833a31…f245`／`3a33db76…fe25`／`e374f10e…8e87`／`8fa33a86…2ded`，依 CR §9.4 ⑥ 停止推送，本條不通過。(v) 合併後 `git diff --numstat <merge^1> <merge>` 同 (ii) |
| QA-CR007-15 | — | 合併事實可追溯 | `gh pr view <PR> --json state,mergedAt,mergeCommit,mergedBy`；merge commit parent；合併那次 push 的 rule suite（`gh api …/rulesets/rule-suites?ref=refs/heads/main` 找 after_sha＝merge sha，再查 `…/rule-suites/{id}`） | merge sha、時間（換算 UTC+8）、合併方式、rule suite 的 result（pass 或 bypass）與各規則評估都記錄；required_status_checks 必須為 pass。若為 bypass，品保只記錄，是否接受由審查部／使用者判定 |
| QA-CR007-16 | L8＋S3／S9 | 斷言步驟與 `GOTOOLCHAIN: local` 在 CI 生效（**待 PR 實測**） | 兩個 run 三個 job 的完整 log | (a) 三個 Go job 各有步驟「Assert Go toolchain is go1.27.4 (SCR-053)」，位於 setup-go 之後，結果 success；log 有 `go env GOVERSION=go1.27.4`；secrets-gitleaks **沒有**此步驟。(b) 三個 Go job 的 setup-go 步驟環境輸出為 `GOTOOLCHAIN='local'`（基準為 `'auto'`，`01` 第 177 行；任一 job 仍為 `'auto'` 即不通過）。(c) 與 QA-CR007-1、3 合併判讀：L3 抓有訊息的切換，L1 的 GOROOT 抓無訊息的切換，L8 與 (b) 證明設定生效；三者不能互相取代。(d) 斷言失敗路徑只有本機模擬（審查部 §8 已記），CI 上不實驗；品保不要求為此推負向測試分支 |
| QA-CR007-17 | S8 | PR #37 在本 CR 進 main 後的同步重驗 | PR #37 同步後新 head 的 run、`gh pr diff`、`go-test-json` | 同步用一般 merge（不 rebase、不 force push）；新 head 相對「main＋#37 原改動」**沒有別的差異**（原改動＝只新增 `internal/httpapi/method_not_allowed_test.go`，+69；若 head 又有新 commit，以新 head 為準重查）；四項 required check 綠；pass＝main 基準＋#37 新增測試（目前 head `80bac18a` 的舊 run 是 189＝181＋8，**該 run 不得用於合併**，須用新 run）；unit-test 與 sca 的 Go 版本為 go1.27.4。#37 是否補足 DEF-PR36-01，由品保另依 PR #36 結論第 97 行的判準驗，不併入本條 |

取證時點見品保部 §2.3。本機結果不得替代 CI 結果。

### 9.4 執行步驟與核准閘門

| 步驟 | 內容 | 執行者 | 前置條件 | 產出 |
|---|---|---|---|---|
| ① | 各部門對本 CR 做影響分析（v0.1 已完成；對 v0.2 的書面確認見 §4.1。審查部已裁示須由各部門本人出具綁新版正文與新 SUMS 的書面；對本 v0.4 見 §4.2、§4.3，狀態為待出具） | 企劃／設計／研發／安全／品保 | 本 CR 送出 | 綁定當時正文 sha256 的評估 |
| ② | 安全部依 39 號 §10 核對草稿（對 v0.1 已出具 39 號 v0.2；對 v0.2 已出具 12 號，現行檔內容 v0.3 已改綁 CR v0.2。是否須再出綁 v0.3 的書面見 §4.2） | 安全部 | ① | 39 號／12 號核對結果或修訂 |
| ③ | 審查部審查 | 審查部 | ② | 審查紀錄 |
| ④ | 使用者拍板 | 使用者 | ③ | 拍板紀錄（總協調登記） |
| ⑤ | 使用者在**維運部聊天裡親口同意推送**，核准綁定當時完整 SHA；代理人轉述不算 | 使用者 | ④ | 聊天中的同意訊息 |
| ⑥ | 推送前 `git fetch`：確認 main 的 workflow 仍為 `06833a31…`、go.mod 仍為 `3a33db76…`（不符即**停止推送**）。以單一 commit 推送（擬議 `97033905`，若重做則改綁新 SHA 並回到 ⑤）。開 PR，標 `CR-006` 不得誤用，標 **`CR-007`** | 維運部 | ⑤ | PR 連結、head SHA |
| ⑦ | PR 最新 head 四項全綠，L1～L8 取證（`docs/09-cicd-env/evidence/cr-007/`）；把 head SHA 提供給安全部 | CI（維運取證） | ⑥ | run 連結、log、head SHA |
| ⑧ | 安全部對同一 head 依 S2／§9 確認（建議獨立重跑） | 安全部 | ⑦ | 確認／重跑證據 |
| ⑨ | 品保核對 ⑧；安全部書面確認與 ⑧ 綁同一 head；品保完成合併前驗收。⑧⑨ 都完成才可進 ⑩ | 品保／安全 | ⑧ | 核對紀錄；書面確認 |
| ⑩ | 審查部對同一 head 說「可合併」；head 一變即失效，回到 ⑦ | 審查部 | ⑨ | 「可合併」紀錄 |
| ⑪ | **使用者本人合併**（D-09 核對 head＝⑨⑩ 所載 SHA） | 使用者 | ⑩ | merge commit |
| ⑫ | 合併後 main push run 四項全綠且 L1～L8 成立（S3） | CI（維運取證）、品保 | ⑪ | main run 連結 |
| ⑬ | G404 金絲雀（S4）：合併後 7 日內；分支 `canary/cr007-g404-red`（**尚未建立、尚未推送**）；樣本在該分支上的路徑為 `internal/cr007canary/canary.go`。本機已先產生樣本：`/workspace/rebuild/cr-007/evidence-canary-g404-sample/internal/cr007canary/canary.go`，sha256 `85a5477ceda79813088f1470727f4d1ff2fce241bc145a689892f8d4779126a4`。內容沿用 CR-006 樣本 `/workspace/ops-cr006-canary/internal/cr006canary/canary.go`（sha256 `b3df0e7c51f6141e1404d8362a17ae93601dc86842cec0d72e6f81deb189c8a6`）與 repo 內 `docs/09-cicd-env/evidence/cr-005/11-canary-g404-token.go.txt`（sha256 `34e1eaa832737090288abd40d85db040662fee1fd36ac02a8d3f0f34de0c55b0`），只改套件名／註解，`rand.Intn` 仍在第 12 行。**推分支前**須使用者本人在維運部聊天核准並綁定當時完整 SHA（轉述不算；t432s1679 原話尚未取得）。預期紅燈（G404 HIGH、Issues 1、exit 1，觸發列預期 `canary.go:12`）後刪分支；記載 `ls-remote` 確認不存在的時間（與刪除操作時間分開） | 維運（執行）、安全（覆核）、使用者（核准推分支） | ⑫＋使用者核准 | 紅燈 run／log、分支已刪證明；本機樣本與來源 sha256 |
| ⑭ | 更新 `docs/09-cicd-env/01-ci-pipeline-v0.2.md` §2.1（以 v0.2.6 草稿為底補合併 SHA／run）、證據 `docs/09-cicd-env/evidence/cr-007/` 入庫（文件 PR，推送須使用者核准）；本機新增 `env-go1274.sh`。03 號改版由安全部依 S5 辦理，維運不改 `docs/06-security` 原檔。39 號現行檔（內容 v0.3）S5 **建議** 03／01 在 S3 之後即可改、不必等 S4（等 S4 亦接受；此建議在 39 號 v0.2 已寫入，現行檔維持）。v0.3 與本 v0.4 將此時點列為待確認，**尚未定案**。01-ci-pipeline 草稿本次未改（不必出 v0.2.7） | 維運部 | ⑫；03／01 時點待確認（見 §9.5） | 文件 PR；環境檔 |
| 後續 | S6 G5 清單；SCR-053 在 S2、S3 證實後於文件結案；PR #37 依 S8／D-10 同步；政策與 workflow 落差另案 | 各負責角色 | 各自時點 | — |

- ⑤ 之前維運部不推送、不開 PR、不改 GitHub 任何設定。
- 任何推送、開 PR、改 PR 描述，都要使用者本人在維運部聊天以自己的話核准，並綁定當時完整 SHA；SHA 一變須再核准。代理人轉述不算。

### 9.5 待確認事項

| 項 | 內容 | v0.4 狀態 |
|---|---|---|
| 1 | 安全部依 39 號 §10 核對 CR 草稿 | **對 v0.1 已完成**：39 號 v0.2（sha256 `03ec986f…4f9e`）同意進入 PR 階段，必改項無；該版綁的是 CR v0.1 與 SUMS `a31ada44…`。**對 v0.2 已完成**：12 號（sha256 `2c8fe999…6bf3`）確認 §10 對 v0.2 仍成立，並接受 L1／L8 升為判定；39 號現行檔（內容 v0.3，`35766d4a…740a`）已改綁 CR v0.2 與 SUMS `a7657401…`。11 號只是佐證。審查部已裁示須再出綁新版的書面；對本 v0.4 待安全部本人出具綁 v0.4 正文與新 SUMS 的書面（見 §4.2、§4.3） |
| 2 | 各部門影響分析與對 v0.2 的確認 | **對 v0.1、v0.2 已取得**（路徑、sha256 與綁定版本見 §4、§4.1）。**維運不宣稱各部門已確認本 v0.4**。審查部已裁示不接受維運差異聲明代替各部門書面；各部門書面對 v0.4 的狀態是「待各部門本人出具綁 v0.4 正文與新 SUMS 的書面」（見 §4.2、§4.3） |
| 3 | README 釘版句納入本體同一 commit | **安全部已接受**（39 號 v0.2 當時已接受；現行檔與 12 號亦接受）；審查部 S1 傾向接受。維持同一 commit |
| 4 | 斷言步驟在 CI 的實跑結果（L8）與 `GOTOOLCHAIN: local` 在 Actions 是否生效 | **待 PR 實測**（維持安全部 (a)；本機不能代替） |
| 5 | 使用者拍板，以及推送／開 PR／金絲雀核准 | **待確認**。t432s1679（2026-11-19 16:01）只是 Grok Bot 轉述，不得當作核准；須使用者在維運部聊天室以自己的話、綁定當時完整 SHA 的原話。原話尚未取得 |
| 6 | 39 號、go-2026-6859 證據、cr-007-review 證據、本 CR 目錄尚未入 origin/main | **維持**（入庫由總協調／安全部安排；維運不改 06-security 原檔）。**簽核呈報須寫明審查對照的是本機雜湊**（審查部 S4） |
| 7 | L5 Files／Lines、L7 pass 數的 merge-base 基準 | **L5 已取證**：run 41777183872 log 為 57／7485（維運 `gh run view --log`）。**L7 CI artifact 已過期**（total_count=0），基準以品保本機重跑 181 為準，PR 時再取 CI artifact。**推送前若 main 前進，須再取**（審查部 S3） |
| 8 | 39 號 S5 建議：03 號 §2 與 01-ci-pipeline §2.1 在 S3 之後即可改，不必等 S4（等 S4 亦接受） | **待確認**（此為 39 號 v0.2 起的建議，現行檔內容 v0.3 維持；企劃部評估 v0.2 對兩種時點均無異議、不改範圍；維運尚未把 ⑭ 改成已定案的新時點） |
| 9 | 預先核准清單：CR-007 結案後建議把「Go 修補版精確釘版升級」寫進該清單 | **待確認**。建立清單屬流程變更，須使用者拍板（審查部 S6）。清單目前不存在 |
| 10 | G404 樣本具體路徑（審查部 S7） | **v0.2 已寫明，v0.3 與本 v0.4 維持**（§9.4 ⑬）；本機樣本已產生並計算 sha256；未建分支、未推送 |
| 11 | L7／QA-CR007-7 的「§1 第 5 項」易被讀成 CR 自己的 §1（審查部 S9） | **本 v0.3 已在 CR 自己的 L7 文字改寫為「品保部.md §1 第 5 項」（本 v0.4 維持）**。§9.3 逐字引入的 QA-CR007-1～17 與共通規則**未改**（QA-CR007-7 原文仍作「§1 第 5 項」）。**QA-CR007-7 原文待品保下次改版時同步**，若改 QA 原文須由品保改版後給新 sha256 |

## 10. 修訂紀錄

| 版本 | 日期 | 角色 | 內容 |
|---|---|---|---|
| v0.1 | 2026-11-19 | 維運部 | 初稿。基準 main `00fedc2d`；擬議 commit `97033905`（未推送）。依 39 號 S1～S9（第 151～159 行）與補充要求：三個 Go job 設 job 層級 `GOTOOLCHAIN: local` 並加斷言步驟；L8 待 PR 實測；與 Grok Bot 原清單的差異見 §1.4。舊 commit `39e831bd` 與舊 patch 已作廢 |
| v0.2 | 2026-11-19 | 維運部 | 處理審查部退回 CR007-R1 與各部門評估。v0.1 原檔與既有證據未覆蓋；另存 `CR-007-ci-go-1.27.4-v0.1.bak.md`（sha256 仍為 `2e367133…f2de`）與 `SHA256SUMS.v0.1`（`a31ada44…20e6`）。主要改動：（1）§4 填入企劃／設計／研發／品保逐字列與安全部 39 號 v0.2 書面結論，並加審查列；新增 §4.1 各部門對 v0.2 須重新確認的項目。（2）品保 M1：§5.1 L2 快取雜湊段由誤值 `cf6b0d42…a025` 改為 `fa608eb4…685b`（已與 run 41777183872 log 及 `sha256(sha256(go.sum))` 核對）。（3）品保 M2：L1 末句與 L8 改為判定 `GOTOOLCHAIN='local'`，對齊 QA-CR007-16(b)。（4）§9.3 逐字引入品保 QA-CR007-1～17 與共通規則；明寫 39 號 §9 第 4 項 CI 不適用。（5）採納品保不阻擋建議：寫入 L5 57／7485、L7 基準 181（artifact 過期）、L6 變更前改用 PR #37 run 44481880764（1／0／0、exit 3）。（6）審查部 S3：§5.1／§9.5 寫明推送前若 main 前進須再取 L5／L7；S4：簽核呈報須寫明本機雜湊；S5：t432s1679 僅為轉述，授權以維運部聊天原話綁 SHA 為準；S6：預先核准清單列待確認；S7：§9.4 ⑬ 寫明樣本路徑與 sha256。（7）研發部：引用改為「39 號 §10 第 7 項（v0.2 第 216 行）」；§4／§6 敘明 patch 範圍。（8）安全部 39 號 v0.2 已取得（sha256 `03ec986f…`）；README 同一 commit 已接受；S5「03／01 於 S3 之後」列待確認。（9）設計部查證點：官方 tarball sha256 `7226736c…4840` 已與 go.dev 及安全部紀錄核對。（10）本機以 `gh` 唯讀取到 run 41777183872 全 log（安全部先前未登入為 403）。未改 commit `97033905`／patch／proposed.yml／go.mod.proposed；未推送；01-ci-pipeline 草稿未改（不必出 v0.2.7）。完整 diff 見 `CR-007-ci-go-1.27.4-v0.1-to-v0.2.diff`。 |
| v0.3 | 2026-11-19 | 維運部 | 處理審查部複審 #01 退回（必改 CR007-R2）與建議 S8、S9，以及企劃／研發行號提醒。v0.2 原檔與既有證據未覆蓋；另存 `CR-007-ci-go-1.27.4-v0.2.bak.md`（sha256 仍為 `487eaebd655020a3daa2e6a0062642f2aa7b69239f264dfdd43c42c766a37121`）與 `SHA256SUMS.v0.2`（`a7657401e1a58cc765bd8bae27724d66ad17cb46cd4f48bad05799b4d5668b25`）。主要改動：（1）CR007-R2 (a)：§4「範圍與時程」列改逐字引入企劃評估 v0.2（`impact/企劃部.md` sha256 `df155b36b5ddecd4b5f6da20bd6697837e2a7819810402ef998e6f30f646ad3b`，綁定 CR v0.2 正文 `487eaebd…7121`）；附表改列該雜湊與綁定版本；已刪「39 號第 209 行」，改引 CR §1.7、§3。（2）CR007-R2 (b)：引入設計部對 v0.2 的書面確認（`設計部-確認-CR-007-v0.2.md` sha256 `3193d677…b377`；原評估 `40775d22…` 與設計列原文不變）與研發部對 v0.2 的書面確認（`研發部-v0.2-確認.md` sha256 `074f8ec9…47a0`；證據 SUMS `0b67bc47…e941`，8 列）。§9.5／§4.1 的「設計部：請確認」改為已確認並引該書面。（3）CR007-R2 (c)：以安全部 12 號（sha256 `2c8fe999…6bf3`）為對 v0.2 的書面，確認 §10 仍成立並接受 L1／L8 升為判定；11 號（`2ed94afc…42d8`）只是佐證，不能單獨滿足 (c)。39 號現行檔內容為 v0.3（檔名依 D-25 仍帶 -v0.1，sha256 `35766d4a…740a`，287 行，已改綁 CR v0.2 與 SUMS `a7657401…`，L1 改「判定」，S1～S9 在第 152～160 行）；v0.2 快照 `03ec986f…4f9e` 綁的是 CR v0.1，文中逐處寫清。（4）S8／研發部：依 39 號現行檔更正行號（§6.2 第 112 行；§1／§6.1 第 19、22、97、99、101 行；S5 第 156 行、S1 附帶段第 162 行；S1／S2／S9 第 152、153、160 行；§5 風險第 89–93 行），並標明引用的 39 號版本。（5）S9：CR 自己的 L7 文字改為「品保部.md §1 第 5 項」；§9.3 逐字引入的 QA-CR007-1～17 與共通規則未改；§9.5 第 11 項註記原文待品保下次改版時同步。（6）新增 §4.2：列出 v0.2→v0.3 差異對各部門書面的影響，明寫 patch／proposed.yml／go.mod.proposed／commit `97033905` 未變，且**不宣稱各部門已確認 v0.3**；請審查部裁示是否須再出綁 v0.3 的書面。（7）§8 補 39 號 v0.3 複本、v0.2 備份、複審 #01 紀錄與 12 號雜湊。未改 commit `97033905`／patch／proposed.yml／go.mod.proposed；未推送；未改他部門檔案。完整 diff 見 `CR-007-ci-go-1.27.4-v0.2-to-v0.3.diff`。 |
| v0.4 | 2026-12-01（Asia/Taipei，UTC+8） | 維運部 | 依審查部裁示（不接受以維運差異聲明代替各部門書面；以各部門自己寫的失效條款為準，維運不得代判）新增 §4.3 各部門書面失效條款對照表，並將 §4.2 改寫為 v0.3→v0.4 差異聲明。v0.3 原檔與既有證據未覆蓋；另存 `CR-007-ci-go-1.27.4-v0.3.bak.md`（與 `CR-007-ci-go-1.27.4-v0.3.md` 位元組相同，sha256 仍為 `88a5e7c44dda1edad8d69a6d660f56f509759b52e7bf6537940c7dde821c27e1`）與 `SHA256SUMS.v0.3`（`3df57bc6a7d14cf23beb21ccfc092010f3a438032745063da8c12e14e0548084`）。主要改動：（1）§4 開頭與 §4.1 明寫各部門書面對 v0.4 的狀態是「待各部門本人出具綁 v0.4 正文與新 SUMS 的書面」，**不得寫成已確認**；不改各列已引入的他部門原文，也不改引用他部門書面的版本字樣。（2）§4.2 改寫為 v0.3→v0.4：只新增 §4.3、修訂紀錄一列與必要版本字樣；記錄審查部裁示全文要旨；patch／`ci-devsecops.proposed.yml`／`go.mod.proposed`／commit `9703390518f25e162a9d2a7d17bd62d5b0bea120` 未變。（3）新增 §4.3 對照表，條款原文與行號以 `grep -n` 對現檔實測；找不到「正文或 SUMS 改變即失效」句式者（39 號現行檔）寫明未載明，不編造。（4）§9.5 欄名與第 1、2 項改為待出具綁 v0.4 的書面；金絲雀時點、S6／S5 的 03／01 時點、L 判準未改。（5）修正 §8 附件表（v0.3 遺留）。未改 commit `97033905`／patch／proposed.yml／go.mod.proposed；未推送；未改他部門檔案。完整 diff 見 `CR-007-ci-go-1.27.4-v0.3-to-v0.4.diff`。 |
