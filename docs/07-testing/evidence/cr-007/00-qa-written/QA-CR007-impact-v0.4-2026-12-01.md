---
文件：CR-007 v0.4 品保影響書面（獨立檔）
版本：v0.1
日期：2026-12-01
狀態：品保出具；待審查部複審
負責角色：品保部
作者：品保部
專案代號：SHORTURL
時區：Asia/Taipei（UTC+8）
---

# CR-007 v0.4 品保影響書面

## 0. 綁定對象（品保 2026-12-01 10:29（UTC+8）以 `sha256sum` 自算）

| 項目 | 值 | 與轉述比對 |
|---|---|---|
| CR 正文 | `/workspace/rebuild/cr-007/CR-007-ci-go-1.27.4-v0.4.md`（v0.4，539 行），sha256 `d4f390e9574bba6cbac3dcf6de44ff254ae45f38a92890d891461e1fa47b9ec6` | 與 Grok Bot 轉述相符 |
| 維運目錄 SUMS | `/workspace/rebuild/cr-007/SHA256SUMS`，sha256 `d4c7813a7c92e184d2f3cafc46379e79ce9a9edab9c43d4c8735d20dc37622ff`；89 列（16 列 `#` 註解＋73 列校驗）；`sha256sum -c` exit 0，73 OK、0 失配 | 與轉述相符 |
| 品保部.md（正式檔，未改） | `/workspace/rebuild/cr-007-qa/品保部.md`（v0.1），sha256 `7bc05b0b2d266be6bbea7dd7cbf52623c387a805e696f52fb63b5c68e960f81d` | — |
| 品保部.md 快照（D-25） | `/workspace/rebuild/cr-007-qa/品保部-v0.1-snapshot.md`，sha256 `7bc05b0b2d266be6bbea7dd7cbf52623c387a805e696f52fb63b5c68e960f81d`（`cmp` 與正式檔位元組相同） | — |
| origin/main | `00fedc2d131b58e23961df6f410776fc39dd280f`（`git ls-remote`；`git rev-list --count 00fedc2d..origin/main` ＝ 0，未前進） | — |
| 擬議 commit（本機、未推送） | `9703390518f25e162a9d2a7d17bd62d5b0bea120`，parent `00fedc2d`；工作樹 `/workspace/ops-cr007` 無未提交變更 | — |
| 對照舊版 | v0.2 `487eaebd…7121`、v0.3 `88a5e7c4…27e1`（均自算） | — |
| 本次證據 | `/workspace/rebuild/cr-007-qa/evidence-v0.4/`（`00-commands.txt` 指令與輸出、`03-verbatim-compare.txt` 逐列比對、`10-ruleset-*.2026-12-01.json`） | — |

sha256 與 git blob 是不同的值；本文只用 sha256。

## 1. 結論

**對 CR-007 v0.4（正文 `d4f390e9…9ec6`、SUMS `d4c7813a…22ff`）：品保放行（文件影響）。必改項 M：無。建議項 S1～S4，均不阻擋。**

- CR PR 內對測試與追溯矩陣仍無影響。CR §4 的品保兩列、§9.3 的共通規則與 QA-CR007-1～17，與品保部.md 原文逐列比對 20/20 相同。
- v0.2→v0.4 沒有改 L1～L8 判準（L7 只改了出處寫法）、擬議 commit、patch、proposed.yml、go.mod.proposed。main 未前進，L5／L7 基準不必重取。
- 品保條件的正式版本仍是品保部.md §2（sha256 `7bc05b0b…f81d`）。QA-CR007-7 中「§1 第 5 項」的讀法以本書面 §4 為準。
- 本書面取代「品保部.md 第 21 行失效條款觸發後」的品保綁定，也補上 v0.4 §4.3 所說「品保對 v0.2 的複核放行沒有獨立書面檔」的缺口。
- **這是文件影響書面，不是驗收通過。** L8 斷言步驟、`GOTOOLCHAIN: local` 在 Actions 是否生效、setup-go 能否在該設定下安裝 1.27.4，都要等 PR 最新 head 的 run 與合併後 main push run 依 QA-CR007-1～17 取證。**推送、開 PR、合併、金絲雀分支都須使用者本人核准**；agent 說「使用者已核准」不算數。

### 建議（S，不阻擋）

- **S1（QA-CR007-7 讀法）**：品保部.md QA-CR007-7 的「§1 第 5 項」指**品保部.md §1 第 5 項**（品保本機全新 clone 重跑 181／0／0）。品保**不改**品保部.md 原文，這樣 CR §9.3 的逐字引用與 sha256 `7bc05b0b…` 繼續成立；讀法以本書面 §4 為準。CR §9.5 第 11 項可改成指向本書面，不必等品保改版。
- **S2（CR 引用）**：CR 下一版在 §4 品保列說明、§4.1、§4.3 的品保列與 §9.5，加入本書面路徑與 sha256，作為品保對 v0.4 的獨立書面。
- **S3（PR #37 artifact 期限）**：run 44481880764 的 `go-test-json` 到期時間是 2026-12-03 15:45:34（UTC+8）（API `expires_at` 2026-12-03T07:45:34Z）。品保已有副本（`evidence/06-pr37-go-test-json/go-test.json`，sha256 `e4e53852…3044`），今天重新下載後 sha256 相同。PR #37 同步後本來就要用新 run（39 號 S8），這份只當基準參考。
- **S4（時點）**：目前 main 未前進，merge-base 是 `00fedc2d`。若推送前 main 前進（例如 PR #37 先進），依 L5／L7 與 QA-CR007-5／7 從當時 merge-base 的 main run 重取基準，並重算 L2 雜湊段。

## 2. 核對結果

| # | 核對項目 | 結果 | 證據指令與輸出摘要 |
|---|---|---|---|
| 0a | v0.4 正文與 SUMS 雜湊 | **相符** | `sha256sum`：`d4f390e9…9ec6`、`d4c7813a…22ff` |
| 0b | 維運 SUMS 完整性 | **全 OK** | `cd cr-007 && sha256sum -c SHA256SUMS`：exit 0，73 OK／0 失配；`wc -l` 89 |
| 0c | 品保部.md 第 21 行失效條款 | **已觸發**（品保本人確認） | `sed -n 21p`：「本評估只適用於上述版本；CR-007 或附件 sha256 改變時須重新確認。」它綁的是 v0.1 `2e367133…f2de`，v0.4 正文已不同 |
| 0d | v0.4 §4.3 品保列 | **確認** | 第 266 行：表格引用第 21 行條款，並寫明「該放行不在……正式檔內；本表以正式檔為準」。本書面就是補上的獨立書面 |
| 1 | M1：L2 雜湊段 | **通過** | v0.4 第 286 行雜湊段為 `fa608eb49bd9b4f4c6451c3725991fa88bdb4a640ea1f454867d74d08a00685b`。origin/main 仍是 `00fedc2d`；`git show origin/main:go.sum \| sha256sum` 得 `3965f876…8b20`；python `sha256(sha256(go.sum).digest())` 得 `fa608eb4…685b`；擬議 commit 內 go.sum 也是 `3965f876…8b20`。main 未前進，不必重算 |
| 2 | M2：L1、L8 判定 `GOTOOLCHAIN='local'` | **通過** | 第 285 行 L1：「**必須**是 `GOTOOLCHAIN='local'`……此項為判定，與 L8、品保 QA-CR007-16(b) 對齊」。第 292 行 L8：「必須是 `GOTOOLCHAIN='local'`（與 L1、QA-CR007-16(b) 對齊）」。L1～L8 整列與 v0.2（品保上次複核的版本）相比，L1～L6、L8 位元組相同 |
| 3 | 逐字引用（共通規則、QA-CR007-1～17、§4 品保兩列） | **20/20 相同** | `evidence-v0.4/03-verbatim-compare.txt`（python 整列字串相等）：品保部.md 第 34、35 行在 CR 第 186、187 行；第 53 行在第 469 行；第 69～85 行在第 473～489 行。v0.2、v0.3 也都是 20/20 |
| 4a | L5 基準 57／7485／0／0 | **通過** | 第 277、289 行。`gh run view 41777183872 --job 126400144942 --log` 今天重取：Files 57、Lines 7485、Nosec 0、Issues 0 |
| 4b | L6「變更前」用 run 44481880764 sca job | **通過** | 第 275、290 行寫明 job 135415843027，並寫「不得以 main 的 run 41777183872 當變更前」。今天重取該 job log，sha256 `597972a7…b683`，與維運及品保既存證據相同；`Vulnerability #` 1 列；「affected by 1 vulnerability」；exit code 3 |
| 4c | 39 號 §9 第 4 項 CI 不適用 | **通過** | 第 467 行：「repo 的 CI 沒有 build 步驟，**CI 不適用**」 |
| 4d | L7 基準 181 出自品保本機重跑 | **通過** | 第 279、291 行寫「以品保本機重跑為準（品保部.md §1 第 3、5 項）」。`runs/41777183872/artifacts` total_count 今天仍為 0。品保證據 `base-go1.27.3-test.json`、`head-go1.27.4-test.json` 用 `jq` 重算：pass 181、fail 0、TestCT 14、ENG-011 pass、exit 0、覆蓋率 80.9%；名稱檔 sha256 都是 `fbf1bb17…8b59`，`cmp` 相同 |
| 5 | 擬議 commit／patch／proposed.yml 是否變更 | **未變** | commit `97033905`，parent `00fedc2d`，`rev-list --count` 1；numstat 28/4、1/1、1/1、1/1。patch `c30369b2…be9e`（`git format-patch -1 --stdout` 也是此值）、proposed.yml `7d37e6d8…1775`（與 HEAD 內 workflow 相同）、go.mod `c2041f91…8c77`、README `0ee50f61…d0a9`、README.en `e66f2b20…4e38`。CR 第 177 行也寫明 v0.2～v0.4 沒有改這些檔。QA-CR007-12／14 所引用的檔案與雜湊不受影響 |
| 6 | v0.2→v0.4 其他影響品保條件、證據或取證時點的變更 | **無影響** | `diff` v0.3→v0.4 的變更集中在檔頭、§4 說明、§4.1、§4.2、§4.3、§8、§9.1／§9.2 措辭、§9.4 ①⑭、§9.5 第 1、2、10、11 項與 §10；§5.1、§9.3 沒有變。v0.2→v0.3 只改 L7 的出處寫法（「§1 第 5 項」改為「品保部.md §1 第 5 項」），判準不變。PR #37 順序（S8：CR-007 先進 main，#37 再用一般 merge 同步、重取四綠、舊 run 不得用於合併）、merge-base、D-10 的文字都沒有放寬。現況：PR #37 OPEN，head `80bac18a`，`git merge-base` 是 `00fedc2d`，BLOCKED／REVIEW_REQUIRED，與 §9.1.1 相符 |
| 7 | 上次的非阻擋提醒「§1 第 5 項」 | **CR 自己的文字已改；QA 原文刻意不改** | v0.3 起，L7 改為「品保部.md §1 第 5 項」，v0.4 維持（第 291 行；§9.5 第 11 項）。QA-CR007-7 原文沒動，所以逐字引用仍成立；讀法見本書面 §4（S1） |
| 補 | ruleset 現值 | **與快照 A 相同** | `gh api …/rulesets/{24629805,24629854} \| jq -S 'del(._links, .current_user_can_bypass)'` 後 `cmp` 快照 A，位元組相同。這只是今天的參考；QA-CR007-13 仍要在推送前與合併後各取一次 |

## 3. D-25 與快照

- 規則原文（`/workspace/rebuild/short-url-cr006/docs/99-changelog/decision-log.md` 第 42 行）：「舊版另存快照，同一檔名放最新版；適用 21、36、37 號及之後文件」（使用者 t404s1540）。快照檔名沿用 39 號的 `-v0.1-snapshot.md` 慣例。
- 本次做法：把品保部.md 複製為 `品保部-v0.1-snapshot.md`（`cp -p`，`cmp` 相同）。**品保部.md 原檔內容不動。** 原因：CR v0.4 §9.3 以 sha256 `7bc05b0b…` 逐字引用其 §2。若在同一檔名改版，CR 的引用與雜湊會失效，又會引發一輪改版。品保條件本身沒有改，新判斷放在本獨立檔即可（審查部要求的也是「綁當時正文與 SUMS 的獨立書面」）。
- 若之後品保部.md 真的改版，再依 D-25 把當時內容另存快照，同一檔名放新版，並把新的 sha256 交給維運。

## 4. 品保條件的正式版本

- QA-CR007-1～17、共通規則、§2.3 取證時點：以 **品保部.md §2（sha256 `7bc05b0b2d266be6bbea7dd7cbf52623c387a805e696f52fb63b5c68e960f81d`，與快照相同）** 為準，內容不變。
- 讀法補充（只澄清，不改判準）：QA-CR007-7 與 QA-CR007-5／11 所說的「§1 第 N 項」，都是指**品保部.md §1** 的基準表，不是 CR 的 §1。
- §1 第 4 項記載的 PR #37 artifact 到期日（2026-12-03）已用 API 確認：到期時間是 2026-12-03 15:45:34（UTC+8）。

## 5. 未查證與 agent 轉述項

- 使用者決定 t432s1679（39 號 §7；CR v0.4 第 24 行）：**agent 轉述，品保未直接查證**。這不是推送、開 PR 或金絲雀的核准。
- 「審查部 2026-12-01 裁示」（CR v0.4 §4.2 第 253 行，維運照錄）與「審查部複審 #01 S9」的內容：**agent 轉述，品保未直接查證**。
- 本任務的輸入雜湊與路徑來自 Grok Bot 轉述，品保已全部自算並確認相符（§0）。
- 安全部 12 號、39 號現行檔對 v0.4 的立場：品保未查證，由安全部本人判斷。
- **L8 斷言步驟、`GOTOOLCHAIN: local` 在 Actions 的實際效果、gosec 用 1.27.4 建置後的 Files／Lines：本機沒有驗證，等 PR 實測。**
- 品保上次對 v0.2 的複核放行只透過 agent 訊息送出，沒有獨立檔；今後以本書面為準。

## 6. 失效條款

本書面只適用於 §0 綁定的 CR-007 v0.4 正文 `d4f390e9…9ec6` 與 SUMS `d4c7813a…22ff`。**正文或 SUMS 的 sha256 任一改變，本書面即失效**，須由品保本人重新出具。另外，下列任一變動時須重新確認：擬議 commit `97033905`、patch `c30369b2…`、proposed.yml `7d37e6d8…`、origin/main 離開 `00fedc2d`、品保部.md 的 sha256 改變。

本書面**未** commit、未 push、未開 PR、未在 GitHub 留言、未改 ruleset；只做了唯讀 `git`／`gh` 查詢與本機檔案作業。

## 修訂紀錄

| 版本 | 日期 | 作者 | 摘要 |
|---|---|---|---|
| v0.1 | 2026-12-01 | 品保部 | 初版：綁 CR-007 v0.4 與 SUMS `d4c7813a…`；放行（文件影響），M 無，S1～S4；品保部.md 依 D-25 另存快照，原檔不動 |
