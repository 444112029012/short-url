# CR-007 G404 金絲雀取證（workflow_dispatch run 46590628266）

- 部門：維運部
- 日期：2026-12-01（Asia/Taipei，UTC+8）
- 核准：使用者在維運部聊天 t142u（2026-12-01 14:26，Asia/Taipei，UTC+8）原話核准，範圍僅限：把本機 commit `de0d3225d1288eea5332aff3466166128ee3b744` 推送到分支 `canary/cr007-g404-red`，對該分支以 `workflow_dispatch` 跑 `ci-devsecops.yml`（不開 PR、不合併），取得紅燈證據後刪除該遠端分支。
- 未做：開 PR、合併、推其他分支、動 main、改 ruleset、動 PR #37。

## 1. 推送前核對

核對時間：2026-12-01 14:27:28（Asia/Taipei，UTC+8）。工作樹：`/workspace/ops-cr007`。

| 項目 | 結果 |
|---|---|
| 目前分支 | `canary/cr007-g404-red` |
| HEAD | `de0d3225d1288eea5332aff3466166128ee3b744`（與核准 SHA 相同） |
| parent | `90e55d61aea20d0a6eb021872ae8557a6c6b84ae` |
| 工作樹 | 乾淨（`git status --porcelain` 空） |
| 遠端 | `git ls-remote --heads origin 'canary/*'` 當時無結果；無 upstream |

核對通過後才推送。

## 2. 推送

指令（未加 `--force`）：

`git push origin de0d3225d1288eea5332aff3466166128ee3b744:refs/heads/canary/cr007-g404-red`

- 結果：`[new branch] de0d3225d1288eea5332aff3466166128ee3b744 -> canary/cr007-g404-red`
- 推送完成時間：2026-12-01 14:27:41（Asia/Taipei，UTC+8）
- 推送後 `git ls-remote --heads origin canary/cr007-g404-red`：`de0d3225d1288eea5332aff3466166128ee3b744	refs/heads/canary/cr007-g404-red`
- GitHub 回傳建議開 PR 的 URL；**未開 PR**。本機分支未設 upstream。

## 3. workflow_dispatch

指令：`gh workflow run ci-devsecops.yml --ref canary/cr007-g404-red -R 444112029012/short-url`

- 發出時間：2026-12-01 14:27:50～14:27:54（Asia/Taipei，UTC+8）
- 得到 run：[46590628266](https://github.com/444112029012/short-url/actions/runs/46590628266)
- event=`workflow_dispatch`，head_branch=`canary/cr007-g404-red`，**head_sha=`de0d3225d1288eea5332aff3466166128ee3b744`**（與核准 SHA 相同）
- actor／triggering_actor：`444112029012`
- 開始：2026-12-01T06:27:53Z ＝ 2026-12-01 14:27:53（Asia/Taipei，UTC+8）
- 完成（`updated_at`）：2026-12-01T06:29:07Z ＝ 2026-12-01 14:29:07（Asia/Taipei，UTC+8）
- 整次 run：`status=completed`，`conclusion=failure`（因 sast-gosec 紅燈，屬預期）
- 該分支上僅此一個 run；push 到非 main 分支不會觸發此 workflow（觸發條件仍是 pull_request[main]、push[main]、workflow_dispatch）。

## 4. 四項 job 結論

| Job | Job ID | 結論 | 開始～完成（Asia/Taipei，UTC+8） | URL |
|---|---|---|---|---|
| sast-gosec | 142447314672 | **failure** | 14:27:57～14:29:07 | [job](https://github.com/444112029012/short-url/actions/runs/46590628266/job/142447314672) |
| unit-test | 142447314990 | success | 14:27:57～14:29:01 | [job](https://github.com/444112029012/short-url/actions/runs/46590628266/job/142447314990) |
| secrets-gitleaks | 142447315074 | success | 14:27:57～14:28:03 | [job](https://github.com/444112029012/short-url/actions/runs/46590628266/job/142447315074) |
| sca-govulncheck | 142447315134 | success | 14:27:58～14:28:15 | [job](https://github.com/444112029012/short-url/actions/runs/46590628266/job/142447315134) |

sast-gosec 失敗步驟為「Run gosec (block HIGH/CRITICAL)」（conclusion=failure）。其前的 checkout、setup-go、斷言步驟「Assert Go toolchain is go1.27.4 (SCR-053)」、Install gosec、Verify gosec module hash (CR-002) 皆為 success。三個 Go job 的斷言步驟 log 皆有 `go env GOVERSION=go1.27.4`。sca-govulncheck「Run govulncheck」仍為 `No vulnerabilities found.`。unit-test 全綠。

## 5. sast-gosec 紅燈細節（與計畫／本機 gosec 相符）

取 log：`gh run view 46590628266 -R 444112029012/short-url --log`（2026-12-01 14:29:35，Asia/Taipei，UTC+8）。命令列仍為 `"$(go env GOPATH)/bin/gosec" -fmt=text -no-fail=false -severity=high -tests ./...`。

「Run gosec」步驟 log（`job-sast-gosec.log` 列號）：

```
[/home/runner/work/short-url/short-url/internal/cr007canary/canary.go:12] - G404 (CWE-338): Use of weak random number generator (math/rand or math/rand/v2 instead of crypto/rand) (Confidence: MEDIUM, Severity: HIGH)
    11: 	for i := range b {
  > 12: 		b[i] = alphabet[rand.Intn(len(alphabet))]
    13: 	}

Summary:
  Gosec  : dev
  Files  : 58
  Lines  : 7500
  Nosec  : 0
  Issues : 1

##[error]Process completed with exit code 1.
```

| 項目 | 預期 | 本次 CI |
|---|---|---|
| 紅燈 job | sast-gosec | failure（僅此 job） |
| 規則 | G404 HIGH | G404（CWE-338），Severity: HIGH，Confidence: MEDIUM |
| 觸發列 | `canary.go:12` | `internal/cr007canary/canary.go:12`（`rand.Intn`） |
| Summary | Files 58／Lines 7500／Nosec 0／Issues 1 | 完全相同 |
| exit code | 1 | `Process completed with exit code 1.` |

相對 main 合併後綠燈基準（Files 57／Lines 7485／Nosec 0／Issues 0），本 run 為 +1 檔 +15 行、Issues 1，與金絲雀 commit 只新增該 15 行檔案相符。本機事先用同一模組版本 gosec v2.30.0 掃過，結果相同。

**結論：sast-gosec 已依計畫變紅，紅燈證據已取齊，可刪遠端分支。**

## 6. 遠端分支刪除

刪除與確認分開記載（不混為同一時間）。

- 刪除指令：`git push origin --delete canary/cr007-g404-red`（未 force、未刪本機分支）
- **刪除操作時間：** 2026-12-01 14:30:26 發出指令，遠端於 14:30:30 回報 `- [deleted] canary/cr007-g404-red`（Asia/Taipei，UTC+8）
- **`ls-remote` 確認不存在的時間：** 2026-12-01 14:30:33 起查 `git ls-remote --heads origin 'canary/*'` 與 `git ls-remote --heads origin canary/cr007-g404-red`，至 14:30:37 兩次皆無結果（exit 0、無 ref 列）（Asia/Taipei，UTC+8）
- 本機分支保留：`/workspace/ops-cr007` 仍在 `canary/cr007-g404-red`，HEAD 仍為 `de0d3225d1288eea5332aff3466166128ee3b744`，工作樹乾淨，無 upstream。
- `origin/main` 仍為 `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（未動 main）。

## 7. 附件

目錄：`/workspace/rebuild/cr-007/canary-evidence/`。各檔 sha256 與 git blob 分開列於同目錄 `HASHES.txt`，並列入更新後的 `SHA256SUMS`。
