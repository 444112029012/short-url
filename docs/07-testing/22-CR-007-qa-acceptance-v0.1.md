---
文件：CR-007 品保驗收結論（CI 與 go.mod 升 Go 1.27.4，併 SCR-053；PR #38，並含 PR #37 同步與合併）
版本：v0.1
狀態：審查中
負責角色：品保部
最後更新：2026-12-01（Asia/Taipei，UTC+8）
依據：CR-007 v0.4（repo 路徑 `docs/99-changelog/CR-007-ci-go-1.27.4-v0.4.md`；sha256 `d4f390e9574bba6cbac3dcf6de44ff254ae45f38a92890d891461e1fa47b9ec6`，品保 2026-12-01 重算相符；使用者簽核見 decision-log D-29）§5.1 L1～L8；品保條件 `品保部.md` §2 QA-CR007-1～17（v0.1，sha256 `7bc05b0b2d266be6bbea7dd7cbf52623c387a805e696f52fb63b5c68e960f81d`；原件副本 `evidence/cr-007/00-qa-written/品保部.md`）
比對基準：合併前 main `00fedc2d131b58e23961df6f410776fc39dd280f`（PR #36 merge；push run 41777183872）；CR-007 合併後 main `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（push run 46582647201）；PR #37 合併後 main `f2b13c863a25ee9fa6fef813fefea51c789c8e86`（push run 46599040301）
專案代號：SHORTURL
證據路徑：repo `docs/07-testing/evidence/cr-007/`（00 與 A～E 共六集，各附 SHA256SUMS）
---

# CR-007 品保驗收結論

## 0. 結論：**CR-007 品保驗收 PASS；缺陷 0**

QA-CR007-1～17 全部判定完成：15 項通過；QA-CR007-2（L2）依條件原文只記錄、不判定；QA-CR007-15（合併紀錄）已記錄，合併經 bypass，由審查部判定、使用者本人決定是否接受（§4.1）。PR #37 同步與合併也已驗收（§3），**DEF-PR36-01 正式關閉**。驗收過程沒有開新缺陷。

- 本結論由品保部以 GitHub 唯讀查詢（`gh pr view`、`gh run view --log`、`gh run download`、`gh api` GET）與 box 本機實跑取得證據；品保沒有 commit、push、開 PR、在 GitHub 留言或 review、rerun、改 ruleset 或合併。
- 本結論**不是**合併或推送核准，也**不是**對 bypass 的追認。PR #38、PR #37 已分別於 2026-12-01 13:23:50、15:31:19（UTC+8）合併。
- 本文彙整下列 4 份品保書面（§1.1），判定與數值以各書面原文為準；本文未改動任何判定。

## 1. 追溯

### 1.1 綁定文件（sha256 為 2026-12-01 寫入本文前由品保重算）

| 文件 | 本機原件 | repo 副本 | sha256 |
|---|---|---|---|
| 品保條件 `品保部.md` v0.1 | `/workspace/rebuild/cr-007-qa/品保部.md` | `evidence/cr-007/00-qa-written/品保部.md` | `7bc05b0b2d266be6bbea7dd7cbf52623c387a805e696f52fb63b5c68e960f81d` |
| 品保 v0.4 影響書面 | `/workspace/rebuild/cr-007-qa/QA-CR007-impact-v0.4-2026-12-01.md` | `evidence/cr-007/00-qa-written/` 同名 | `4a3774ba7ab62e830984959b473c217e0b5db36e70058ebae15acb86f0523747` |
| ① PR #38 head 書面（head `97033905`、run 46577913581） | `/workspace/rebuild/cr-007-qa/QA-CR007-PR38-head-97033905-run46577913581-2026-12-01.md` | 同上目錄同名 | `3ca49765e219116b251840764854cf98fb3c793c12f9d71699f5af0b51bd6de9` |
| ② CR-007 合併後書面（merge `90e55d61`、run 46582647201） | `/workspace/rebuild/cr-007-qa/QA-CR007-merge-90e55d61-run46582647201-2026-12-01.md` | 同上目錄同名 | `addf72038eebdd2df4553db951fc7cbfbb07b35bd9bb04fb6a1d247dbc5b767d` |
| ③ PR #37 R1 書面（head `158d22f1`、run 46590572090） | `/workspace/rebuild/cr-007-qa/QA-PR37-R1-head-158d22f1-run46590572090-2026-12-01.md` | 同上目錄同名 | `59580ce6eb3d0a6c0c926a0b8ca0997929871761649b62740f8b5fbc04569387` |
| ④ PR #37 合併後書面（merge `f2b13c86`、run 46599040301） | `/workspace/rebuild/cr-007-qa/QA-PR37-merge-f2b13c86-run46599040301-2026-12-01.md` | 同上目錄同名 | `c7e8069b1fda4d74f5c472edc8ee4ef081e6fbe0891cb14f4e97ed9925903e94` |

引用的他部門文件（品保核對其 sha256；在本 docs PR 分支 `docs/cr-007-closeout` 的本機 commit `6579b142` 中，**尚未進 main**）：

| 文件 | sha256 | 用途 |
|---|---|---|
| `docs/06-security/evidence/pr38-97033905/14-security-written-conclusion-PR38-CR-007.md` | `54f6f603e3ba8b2d06b698b2a175861f877458c8a509b2ea5ccb88900b45c203` | QA-10(b)(c) |
| `docs/06-security/evidence/pr38-97033905/15-security-addendum-PR38-O1-runner-image.md` | `b8b475e4037fcae83185276b03a6c03be5582a499444715cdec4b5fe0ec06722` | O1 |
| `docs/06-security/evidence/pr38-97033905/16-security-addendum-PR38-L7-artifact.md` | `6d76a8f0bd08dbe842304050903dd2c484224ebdc8a34ae7fd86acc181176f89` | 安全部 L7 |
| `docs/06-security/evidence/pr37-158d22f1/19-security-written-conclusion-PR37-sync.md` | `a67125ede0d000d8d0cf2b5355d2bd7e92ab69076ea583f6a496880e80653fac` | QA-5 差異判定（§5） |
| `docs/06-security/evidence/main-f2b13c86/22-security-written-conclusion-post-PR37-L5-baseline.md` | `f32c396240228f61452eea7a349a8ab6507442f387a3b8141535f2aba2b8d3c4` | L5 新基準（該目錄 `SHA256SUMS`、`SHA256SUMS.addendum` 品保 `-c` 皆 OK） |
| `docs/gates/review-PR38-merge-bypass-2026-12-01.md` | `bee6ce003992d492afa45ce1da866a47fe18cda3ef91bba5e3d14c931180d17d` | QA-15 bypass 判定 |
| `docs/gates/review-PR37-merge-bypass-2026-12-01.md` | `802d117d61bc10d26d6492566b25b79858d4ded5cad82e27ac5a5c84d31e5c9e` | PR #37 bypass 判定 |

### 1.2 需求 → 變更 → 驗收 → 證據

| 需求 | 變更（CR-007 §1） | 驗收項 | 證據集 |
|---|---|---|---|
| SEC-010（SCA）；GO-2026-6859 | Go 1.27.3→1.27.4，stdlib 修補 | QA-CR007-10、11 | A、B、C、D、E |
| SEC-009（SAST，門檻不變） | gosec v2.30.0 改由 Go 1.27.4 建置 | QA-CR007-4、5 | B、C、D、E |
| NFR-004（CI 門檻） | 四個 required checks 名稱與門檻不變 | QA-CR007-6、13、15 | A、B、C、E |
| SI-05（工具鏈一致）；SCR-053 | go.mod 第 3 行 `go 1.27.4`；三個 Go job 加 job 層級 `GOTOOLCHAIN: local` 與斷言步驟 | QA-CR007-1、3、12、14、16 | B、C、D、E |
| 回歸（單測、CT、覆蓋率） | 無 `.go` 變更（CR-007）；PR #37 只新增測試檔 | QA-CR007-7、8、9、17 | A、B、C、D、E |

### 1.3 證據集與 SHA256SUMS（2026-12-01 品保重算，各集 `sha256sum -c` 全部 OK）

證據自本機 `/workspace/rebuild/cr-007-qa/` 複製，複製後逐檔與本機 `SHA256SUMS`（`29a70496…bda2`，140 列）比對：136 檔全部位元組相同、0 檔不符。未複製的 4 檔是本機的版本快照（`品保部-v0.1-snapshot.md` 與 `品保部.md` 位元組相同，以及 3 份 `SHA256SUMS.*-snapshot`）。各集 SHA256SUMS 為入庫時新產生，路徑相對於該集目錄。

| 集 | repo 路徑（`evidence/cr-007/` 下） | 本機來源 | 檔數 | SHA256SUMS sha256 |
|---|---|---|---|---|
| 00 品保書面 | `00-qa-written/` | `cr-007-qa/`（6 份 .md） | 6 | `b5e25ebab0b90d9ed5b73691763ab341a0e8619296507306517016df9197d6bd` |
| A 基準 | `A-baseline/`（含 `v0.4-check/`） | `evidence/`、`evidence-v0.4/` | 27 | `3095eb966a7bff22685a0bba03a63c6e254c29af8a1eb8cbec6af966ef28383c` |
| B PR #38 head | `B-pr38-head-97033905/` | `evidence-pr38/` | 24 | `9b4f42ee5d8f4f124e7d2cd1e4f697858a8010b262237ada461b9419fdec12cd` |
| C CR-007 合併後 | `C-cr007-merge-90e55d61/` | `evidence-merge/` | 26 | `8d0e35def52cee9dcdf1d18abd450799e24f3d01f9fff2fba1a65ff4af4090c8` |
| D PR #37 R1 | `D-pr37-r1-head-158d22f1/` | `evidence-pr37-r1/` | 28 | `4df91a9bb21efdbbbdd132091bc2d2386d1ca32b9b830d9c5096225443f880ad` |
| E PR #37 合併後 | `E-pr37-merge-f2b13c86/` | `evidence-pr37-merge/` | 25 | `388475035ae54474c0976bb15752910bd8182b009b6203193b2f344769ccd5b0` |

- 檔數不含各集自己的 SHA256SUMS。全部合計約 3.7 MB，最大單檔是完整 run log 與 go-test.json（皆 < 1 MB），比照 CR-006 `evidence/cr-006/` 全量入庫，沒有另外截斷或外置。
- gitleaks 8.21.2 `detect --no-git --redact` 掃描 `evidence/cr-007/`：0 筆。
- 路徑對照：四份書面內寫的 `evidence-pr38/`、`evidence-merge/`、`evidence-pr37-r1/`、`evidence-pr37-merge/`、`evidence/` 分別對應 B、C、D、E、A。書面原文保持不改（sha256 被他文件引用）。
- 舊 PR #37 artifact 副本 `A-baseline/06-pr37-go-test-json/go-test.json` 仍是 `e4e538525beb60e056ada162e8b2d3e24c11a2d570c4d6eb00c9c28b45e03044`，未改動。

## 2. 逐項判定（QA-CR007-1～17）

「head」＝PR #38 head `97033905` 的 run 46577913581（書面①）；「merge」＝`90e55d61` 的 push run 46582647201（書面②）；「R1」＝PR #37 head `158d22f1` 的 run 46590572090（書面③）；「M37」＝`f2b13c86` 的 push run 46599040301（書面④）。

| QA | 對應 | 判定 | 依據摘要 |
|---|---|---|---|
| 1 | L1 | **通過** | head、merge、R1、M37 三個 Go job 皆 spec／`go version`／GOVERSION／GOROOT 為 1.27.4；1.27.3 負向字樣每個 Go job 0（gitleaks 1 處為遠端分支名，見 O2） |
| 2 | L2 | **記錄**（不判定） | key `setup-go-Linux-x64-ubuntu26-go-1.27.4-fa608eb4…685b`；雜湊段與預期相同；前綴 `ubuntu26` 而非 `ubuntu24`，見 O1 |
| 3 | L3 | **通過** | switching／downloading 計數每個 Go job 0（四個 run） |
| 4 | L4 | **通過** | gosec v2.30.0 h1 行 1 列、`gosec h1 OK`（四個 run） |
| 5 | L5 | **通過** | head／merge：57／7485／0／0，與基準相同。R1／M37：58／7554／0／0，+1 檔 +69 行唯一來源是 PR #37 新增測試檔（`-tests`）；安全部 19 號 §5、22 號判定 PASS |
| 6 | NFR-004 | **通過** | 四項 required checks 全 success，名稱與 ruleset 24629805 required contexts 相同；無 `continue-on-error`、無新增 skip |
| 7 | L7 | **通過** | head／merge：pass 181、fail 0、skip 0，名稱指紋 `fbf1bb17…8b59` 與本機基準相同。R1／M37：189、指紋 `adbb2e22…62ae`（181＋`TestUTHR405Allow` 與 7 子測試）；DATA RACE 0 |
| 8 | L7 | **通過** | TestCT pass 14、fail 0（四個 run） |
| 9 | — | **通過** | 本機 Go 1.27.4、`GOTOOLCHAIN=local`，在 `97033905`、`90e55d61`、`158d22f1`、`f2b13c86` 各跑 `go test ./... -count=1 -coverpkg=./... -coverprofile`：exit 0，合計 80.9%（R1、M37 精算 474/586＝80.8874%，與 main `90e55d61` 同法精算相同） |
| 10 | L6＋39 號 §9 | **通過** | (a) 只看「Run govulncheck」步驟：`No vulnerabilities found.`＝1、`This scan also found`＝0（不加 `^`），GO-2026-6859 0（四個 run）。(b)(c) 安全部 14 號 §5 本機重跑，品保核對 `local-aux/` 輸出與 SUMS（書面②） |
| 11 | L6 | **通過** | 相對 PR #37 舊 run 44481880764 的 Symbol 1／0／0（exit 3），現為 0／0／0（exit 0），只有 GO-2026-6859 消失 |
| 12 | SI-05 | **通過** | go.mod 第 3 行 `go 1.27.4`、無 toolchain 行；三處 `go-version: "1.27.4"`、`check-latest: false`、setup-go SHA 不變；job 層級 `GOTOOLCHAIN: local`（gitleaks 無）；兩個 README 第 16 行 1.27.4；merge tree＝head tree |
| 13 | NFR-004 | **通過** | ruleset 24629805、24629854 以 `jq -S 'del(._links, .current_user_can_bypass)'` 濾過後與快照 A `cmp` 位元組相同：推送前（v0.4 書面）、head、merge、R1、M37 各一次 |
| 14 | S1 | **通過** | (i) 1 commit；(ii) 只動 workflow、README.md、README.en.md、go.mod 四檔，與維運 patch 位元組相同；(iii) 不適用；(iv) 基準未變；(v) merge 內四檔 sha256 與 head 相同 |
| 15 | — | **已記錄；bypass 交審查部／使用者** | PR #38 merge commit 合併、無 review；rule suite **5475434888** result `bypass`：24629805 三規則 pass；24629854 `pull_request` fail。見 §4.1 |
| 16 | L8＋S3／S9 | **通過** | 三個 Go job 第 4 步「Assert Go toolchain is go1.27.4 (SCR-053)」success、`GOTOOLCHAIN='local'` 各 1 列、`'auto'` 0（四個 run）；gitleaks 無此步 |
| 17 | S8 | **通過** | PR #37 以一般 merge 同步（head `158d22f1`，parents `80bac18a`、`90e55d61`），無 force push；相對「main＋#37 原改動」無其他差異；四綠；189＝181＋8（書面③）。合併後 M37 結果一致（書面④） |

### 2.1 CR §5.1 L1～L8 總表（以 main `f2b13c86` 為最終狀態）

| L | 判定 | 最終值 |
|---|---|---|
| L1 | PASS | go1.27.4 |
| L2 | 記錄 | `ubuntu26` 前綴、雜湊段 `fa608eb4…685b` |
| L3 | PASS | 0 |
| L4 | PASS | v2.30.0 h1 相符 |
| L5 | PASS | 58／7554／0／0 |
| L6 | PASS | `No vulnerabilities found.` |
| L7 | PASS | 189 pass、0 fail、0 skip；CT 14 |
| L8 | PASS | 斷言步驟 success、GOTOOLCHAIN=local |

### 2.2 新基準（之後的 CR／PR 以此為 merge-base 基準，直到 main 再前進）

| 項目 | 舊基準（main `00fedc2d`／`90e55d61`） | 新基準（main `f2b13c86`、run 46599040301） |
|---|---|---|
| L5 gosec Summary | 57／7485／0／0 | **58／7554／0／0**（安全部 22 號同值） |
| L7 測試數與名稱指紋 | 181，`fbf1bb17009407486524e1af85ea13dbe32194a810f76c133d04ddb377718b59` | **189**，`adbb2e22bbbcd5f3b27103e7e0ee68e99f43122c16477eb920272b9d66fd62ae` |
| 覆蓋率（本機 Go 1.27.4、`-coverpkg=./...`） | 80.9%（474/586） | **80.9%**（474/586＝80.8874%） |
| go-test.json（CI artifact） | — | `b1e607969a4054a54639a8c34dbf784353134e76169465db25c5a298d621a6ef`（含時間戳，每次 run 都會不同，見 O3；比對請用名稱指紋） |

## 3. PR #37 與 DEF-PR36-01

- R1（書面③）：通過，品保角度不阻擋合併。紅綠對照：chi 降到 v5.3.0 時 `POST /health`、`PUT /health` 得 `["GET" "GET"]`（重複）、`QUERY /health` 得 `[]`（缺漏），FAIL、exit 1；v5.4.0 全 PASS（`D-pr37-r1-head-158d22f1/red-green-chi-v530-v540.txt`）。
- 合併後（書面④）：merge `f2b13c86`，tree `9a1ee6cb…` 與 head `158d22f1` 相同；`TestUTHR405Allow` 與 7 子測試在 run 46599040301 全 pass。
- **DEF-PR36-01（輕微，測試缺口）：已關閉**（品保，2026-12-01 15:40（UTC+8））。關閉證據：main `f2b13c86`、push run 46599040301（`E-pr37-merge-f2b13c86/ut-hr-405-events.txt`）。原始缺陷：`evidence/pr36-c2fe8e72/QA-PR36-conclusion-v0.1.md` §4。

## 4. 偏離與觀察

### 4.1 兩次合併經 bypass（只記錄，品保不判定）

| 合併 | rule suite | 明細 | 審查部（文件 sha256 見 §1.1） | 使用者決定 |
|---|---|---|---|---|
| PR #38 `90e55d61` | 5475434888 | 24629805 required_status_checks／non_fast_forward／deletion pass；24629854 pull_request **fail**（"New changes require approval from someone other than the last pusher."）；bypass_actors RepositoryRole 5（pull_request 模式） | 建議判定「可接受」（落在 D-17／RR-011 通則內） | decision-log D-30 記載使用者接受（widget t460s1790）——**agent 轉述，品保未直接查證** |
| PR #37 `f2b13c86` | 5477410739 | 與 5475434888 逐列 `diff` 完全相同 | 建議判定「可接受」 | decision-log D-31 記載使用者接受（t471u、widget t474s1832）——**agent 轉述，品保未直接查證** |

品保只確認：審查部兩份文件與 decision-log D-30、D-31 的文字存在，且 D-30／D-31 引用的審查部文件 sha256 與品保重算相同。是否接受 bypass 不屬品保判定；品保也沒有核對使用者原話。

### 4.2 觀察（不是缺陷）

- **O1 runner image**：`ubuntu-latest` 已滾動為 ubuntu-26.04（`ubuntu26/20261122.9`），所以 L2 快取 key 前綴是 `ubuntu26`；基準 run 41777183872 是 ubuntu24 `20261025.353`。安全部 15 號判定不構成缺陷；是否改釘版由維運另開 SCR。
- **O2**：secrets-gitleaks log 有 1 處 1.27.3 字樣，是遠端分支名 `ci/CR-006-go-1.27.3`，不屬 QA-1 判定範圍。
- **O3**：同名稱集合的 go-test.json 每次 run 的 sha256 都不同（時間戳與耗時），比對以名稱指紋為準。

### 4.3 與 CR 原文的差異

- QA-CR007-2／L2 預期前綴 `ubuntu24`，實際 `ubuntu26`（O1），依條件原文只記錄。
- L7 原文「pass 數＝基準 181」適用於 CR-007 本身（head／merge 皆 181）；PR #37 合併後基準改為 189（§2.2）。

## 5. 未能直接查證的事項

- PR #38 推送、開 PR 與合併是否經使用者本人核准；PR #37 同步推送與合併是否經使用者本人核准：**agent 轉述，品保未直接查證**。品保只確認 merged_by 是 `444112029012`。
- 兩次 bypass 的接受（decision-log D-30、D-31 所載使用者原話）：**agent 轉述，品保未直接查證**。
- 「使用者決定待各部門完成後一起推送 CR-007 文件 PR」：**agent 轉述，品保未直接查證**。
- 安全部 14 號本機重跑、研發部本機證據的產生過程：品保未在場，只核對輸出與 SUMS。
- QA-9 與紅綠對照用的 Go 1.27.4 是安全部解壓的工具鏈（tarball sha256 由安全部與維運核過），品保沒有重新下載驗證。
- GitHub 端 runner image 換版的原因：品保未查證。
- 本文引用的他部門文件與 decision-log D-30、D-31 目前只在本機 commit `6579b142`（未推送）；進 main 後內容若改變，引用要重新核對。

## 修訂紀錄

| 版本 | 日期 | 作者 | 摘要 |
|---|---|---|---|
| v0.1 | 2026-12-01 | 品保部 | 初版：彙整書面①～④；QA-CR007-1～17 判定、L1～L8、新基準（L5 58／7554／0／0、L7 189／`adbb2e22…`、覆蓋率 80.9%）、O1～O3、兩次 bypass 只記錄；證據入庫 `evidence/cr-007/`（00、A～E） |
