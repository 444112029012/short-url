# CR-007 合併後取證（main push run 46582647201）

- 部門：維運部
- 日期：2026-12-01（Asia/Taipei，UTC+8）
- 性質：唯讀取證。未改 workflow、未改 ruleset、未 push、未開 PR、未觸發 workflow、未動 PR #37、未編輯 CR-007 v0.4 正文、未改他部門檔案。
- 帳號：`gh` 以 444112029012 登入，對 `444112029012/short-url` 只讀取 commit、PR、Actions run／log／artifact。
- 判準：`/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.4.md` §5.1 L1～L8（未改該檔）。
- 取 log：`gh run view 46582647201 -R 444112029012/short-url --log`（2026-12-01 13:27，Asia/Taipei，UTC+8）。原始檔與擷取見同目錄 `post-merge-logs/`。

## 1. 合併與 run 核實（不以轉述為準）

以 `gh api`／`gh pr view 38`／`git fetch origin` 後的 `origin/main` 核對，數值相符：

| 項目 | 值 |
|---|---|
| PR | [#38](https://github.com/444112029012/short-url/pull/38)，state=MERGED，title「CR-007: CI 升級 Go 1.27.3 → 1.27.4（GO-2026-6859）＋ GOTOOLCHAIN: local 斷言（SCR-053）」 |
| 合併時間 | API `mergedAt=2026-12-01T05:23:50Z` ＝ **2026-12-01 13:23:50（Asia/Taipei，UTC+8）** |
| merge commit | `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（目前 `origin/main` 與 `repos/.../commits/main` 皆為此 SHA） |
| parents | `00fedc2d131b58e23961df6f410776fc39dd280f`（第一父＝原 main）、`9703390518f25e162a9d2a7d17bd62d5b0bea120`（第二父＝PR head） |
| 作者時間 | commit `2026-12-01T05:23:49Z` ＝ 2026-12-01 13:23:49（Asia/Taipei，UTC+8）；git 顯示 `2026-12-01 13:23:49 +0800` |
| main push run | [46582647201](https://github.com/444112029012/short-url/actions/runs/46582647201) |
| event／branch／head | `push`／`main`／`90e55d61aea20d0a6eb021872ae8557a6c6b84ae` |
| workflow | ci-devsecops |
| 結論 | `status=completed`，`conclusion=success` |
| 開始／完成 | 開始 2026-12-01T05:23:53Z ＝ 13:23:53（UTC+8）；完成（`updatedAt`）2026-12-01T05:25:57Z ＝ **13:25:57（UTC+8）** |

## 2. 四項必要檢查

四項 job 名稱未改，皆為 success。

| Job | Job ID | 結論 | 開始～完成（Asia/Taipei，UTC+8） | URL |
|---|---|---|---|---|
| secrets-gitleaks | 142420762965 | success | 13:23:56～13:24:02 | [job](https://github.com/444112029012/short-url/actions/runs/46582647201/job/142420762965) |
| sast-gosec | 142420763246 | success | 13:23:56～13:25:57 | [job](https://github.com/444112029012/short-url/actions/runs/46582647201/job/142420763246) |
| sca-govulncheck | 142420763299 | success | 13:23:57～13:24:41 | [job](https://github.com/444112029012/short-url/actions/runs/46582647201/job/142420763299) |
| unit-test | 142420763324 | success | 13:23:57～13:25:15 | [job](https://github.com/444112029012/short-url/actions/runs/46582647201/job/142420763324) |

sca-govulncheck 的「Probe dependency graph」「Dependency review (PR only)」為 skipped（push 到 main，屬既有行為，不是失敗）。

## 3. Runner image（四 job 相同；請品保一併收）

四個 job 的「Set up job」皆為：

| 欄位 | 本 run（46582647201） | 基準 run 41777183872（main `00fedc2d`） |
|---|---|---|
| Current runner version | `2.338.2` | （當時記錄見該 run log） |
| Operating System | Ubuntu **26.04.1** LTS | Ubuntu 24.04（Image 名） |
| Image | **ubuntu-26.04** | ubuntu-24.04 |
| Version | **20261122.9.1** | 20261025.353.1 |
| Included Software | [Ubuntu2604-Readme（20261122.9）](https://github.com/actions/runner-images/blob/ubuntu26/20261122.9/images/ubuntu/Ubuntu2604-Readme.md) | （該次 log 對應 24.04 映像） |
| Image Release | [ubuntu26/20261122.9](https://github.com/actions/runner-images/releases/tag/ubuntu26%2F20261122.9) | — |
| Runner Image Provisioner Version | 20261111.635 | 20261021.618（該 run log「Version: 20261021.618」那一組） |

workflow 四個 job 仍是 `runs-on: ubuntu-latest`，本 CR 未改該行。換映像是 GitHub 端把 `ubuntu-latest` 遷到 26.04（官方公告遷移窗 2026-10-19～2026-11-19；見評估檔）。PR #38 head run 46577913581 同樣已是 `Image: ubuntu-26.04`（品保 O1 已記）。本項建議連同 L2 前綴一併轉品保；是否另開 SCR pin `runs-on` 見 `runner-pin-assessment-2026-12-01.md`（只評估、未改檔）。

## 4. L1～L8 逐項

比較基準仍為 merge-base `00fedc2d` 的 main push run [41777183872](https://github.com/444112029012/short-url/actions/runs/41777183872)（L5 Files／Lines 57／7485；L6「變更前」不得用該 run，見下 L6）。本 run 為合併後那一半。

| # | 結論 | 證據摘要 |
|---|---|---|
| L1 | **成立** | 三個 Go job 皆有 `Setup go version spec 1.27.4`、`go version go1.27.4 linux/amd64`、`GOVERSION='go1.27.4'`、`GOROOT='/opt/hostedtoolcache/go/1.27.4/x64'`。setup-go 環境輸出皆為 `GOTOOLCHAIN='local'`（不是基準的 `'auto'`）。以 `grep -E 'go1\.27\.3\|go-1\.27\.3\|spec 1\.27\.3\|/go/1\.27\.3/'` 查三個 Go job：**0 命中**。secrets-gitleaks 的 checkout 出現遠端分支名 `origin/ci/CR-006-go-1.27.3`，該 job 不在 L1 範圍，亦無 setup-go。 |
| L2 | **只記錄，不判定**（前綴已變，轉品保） | 三個 Go job 的 key 皆為 `setup-go-Linux-x64-ubuntu26-go-1.27.4-fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`。**雜湊段**與預期 `fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b` 相符（go.sum 仍為 `3965f876d7567bea9d64c956300bdfc6f6a81d54916aafaffe2f7999d5ca8b20`）。**前綴**為 `ubuntu26`，不是 L2 原文的 `setup-go-Linux-x64-ubuntu24-go-1.27.4-`。依 L2：「若 runner image 使 ubuntu24 段不同，記錄並轉品保」；命中／未命中不作判定。本 run 三個 job 皆 `Cache is not found`（未命中，符合映像／前綴剛變）；sca-govulncheck 寫入該 key，sast-gosec 與 unit-test 為 `Failed to save: Unable to reserve cache`（並行建立，與基準 run 現象同類）。不把前綴差異判成 L1～L8 整體不通過。 |
| L3 | **成立** | 三個 Go job **完整 log**（含斷言、install、vet、test）`grep -cE 'switching to go\|downloading go1\.'` 皆為 **0**。secrets-gitleaks 亦為 0。 |
| L4 | **成立** | sast-gosec「Verify gosec module hash (CR-002)」有 `mod	github.com/securego/gosec/v2	v2.30.0	h1:67aF6LHa7SAL6QEc4es857GrXTT50gUqmrl0XPhtDx0=` 與 `gosec h1 OK`。 |
| L5 | **成立** | 「Run gosec (block HIGH/CRITICAL)」命令列仍為 `"$(go env GOPATH)/bin/gosec" -fmt=text -no-fail=false -severity=high -tests ./...`。Summary：**Files 57／Lines 7485／Nosec 0／Issues 0**，與基準 run 41777183872 相同。步驟 success（exit 0）。硬條件 Issues／Nosec／exit 0 成立；Files／Lines 與 merge-base 基準相同。 |
| L6 | **成立** | **只看**「Run govulncheck」步驟：`grep -c 'No vulnerabilities found.'` ＝ **1**（該步驟輸出恰好一行 `No vulnerabilities found.`）；`grep -c 'This scan also found'` ＝ **0**（不加 `^`）；無 `GO-2026-6859`；步驟 success（exit 0）；同 job L1 為 go1.27.4。相對「變更前」PR #37 run 44481880764（1／0／0、僅 GO-2026-6859、exit 3），本次為 0 個漏洞。未以 run 41777183872 當變更前。 |
| L7 | **成立** | 同 job L1 為 go1.27.4。已下載當次 CI artifact `go-test-json`（id 15454414374，digest 與 zip sha256 皆為 `084942f65387f7dc2a581e2ee702c3411e593f5ca94b1aa9edccf1c3aea0ee14`，到期 2026-12-15 13:25:10（UTC+8）），**不用本機數代替**。`jq`：測試（含子測試）pass **181**、fail **0**、skip **0**；套件層 fail 0。套件層有 1 筆 skip：`github.com/444112029012/short-url/internal/ports`（無測試檔，不計入 L7 的 0 skip）。名稱集合（Package＋Test，`LC_ALL=C sort`）sha256 `fbf1bb17009407486524e1af85ea13dbe32194a810f76c133d04ddb377718b59`，與品保本機基準及 PR #38 head 名稱檔 `cmp` 相同。TestCT_* pass **14**、fail 0。unit-test log 有 `--- PASS: TestENG011_PerSourceIsolationByPeerAddress`。指令為 `go test -race -json ./...`。job log 與 JSON 的 `DATA RACE` 皆 0。 |
| L8 | **成立**（本次為合併後 CI 實跑，不再標「待 PR 實測」） | 三個 Go job 皆有步驟「Assert Go toolchain is go1.27.4 (SCR-053)」，位於 setup-go 之後，conclusion=success；該步驟 log 皆有 `go env GOVERSION=go1.27.4`，步驟 env 為 `GOTOOLCHAIN: local`。setup-go 環境輸出 `GOTOOLCHAIN='local'`（與 L1 一併成立）。secrets-gitleaks **沒有**此斷言步驟。L3 為 0，無切換訊息。 |

**總結：** 四項必要檢查全綠。L1、L3、L4、L5、L6、L7、L8 成立。L2 依原文只記錄：雜湊段相符，前綴因 runner 改為 ubuntu-26.04 變成 `ubuntu26`，已記錄並轉品保。

## 5. 附件

目錄：`/workspace/rebuild/cr-007/post-merge-logs/`（各檔 sha256 與 git blob 見該目錄 `HASHES.txt`，並列入更新後的 `SHA256SUMS`）。主要檔：

- `run-46582647201-all.log`、`run-46582647201-meta.json`、`run-46582647201-artifacts.json`
- `job-{secrets-gitleaks,sast-gosec,sca-govulncheck,unit-test}.log`
- `extract/`：各 job「Set up job」、三個斷言步驟、gosec h1／Run gosec、Run govulncheck、unit-test 測試步驟
- `00-extract.txt`：本取證的列號與計數摘錄
- `go-test-json.zip`（與 API digest 相符）、`go-test-json/go-test.json`、`go-test-names.txt`

本檔自身 sha256／git blob 於寫入定稿後記入 `SHA256SUMS` 與回報。
