# SHORTURL PR #38 合併 ruleset bypass 判定（審查部，QA-CR007-15）

- 文件：PR #38 合併時 rule suite 5475434888（result=bypass）是否可接受
- 日期：2026-12-01
- 時區：Asia/Taipei（UTC+8）；帶 Z 或顯式偏移的來源時間已換算
- 負責角色：審查部
- 作者：審查部
- 專案：SHORTURL（https://github.com/444112029012/short-url/pull/38）
- 性質：只出本機書面；不在 GitHub 留言、不改專案檔、不聯絡其他部門 agent
- 決定權：在使用者。本文件是審查部建議，不是追認本身，也不是對 ruleset 的變更核准

## 0. 綁定

| 項目 | 值 |
|---|---|
| PR | #38，狀態 MERGED；`merged_at` 2026-12-01 13:23:50（Asia/Taipei）；`merged_by` `444112029012`（YSW） |
| merge commit | `90e55d61aea20d0a6eb021872ae8557a6c6b84ae` |
| parents（依序） | `00fedc2d131b58e23961df6f410776fc39dd280f`（原 main）、`9703390518f25e162a9d2a7d17bd62d5b0bea120`（已審 head） |
| 樹物件 | merge 與 head 同為 `3f7ac34d0af979e09b73c8d4c2c893bf45d05942`（相對 head，merge 只超前 1 個 merge commit、檔案差異 0） |
| 現在的 main | `git ls-remote`：`refs/heads/main`＝`90e55d61aea20d0a6eb021872ae8557a6c6b84ae` |
| rule suite（本次） | **5475434888**，`result=bypass`，`ref=refs/heads/main`，`pushed_at` 2026-12-01 13:23:50（Asia/Taipei） |
| 對照 suite（CR-006／PR #31） | **4869407317**，`result=bypass`，`pushed_at` 2026-11-03 09:20:21（Asia/Taipei），before `164b62c9…`、after `1b53fcde…`（即 D-22 所載 merge） |
| main push run | **46582647201**（event=`push`，`head_branch=main`，`head_sha`＝merge commit）；建立 13:23:53、完成 13:25:57（Asia/Taipei）；conclusion success |

本建議只適用於上述 merge／suite／run。main 再前進或另一次合併，須另案判定。

## 1. 建議結論

**建議判定：可接受。** 本次 bypass 落在 D-17 已接受的 RR-011 通則範圍內，且補償控制這一次有做到。這是審查部建議，最終是否接受由使用者決定。

理由摘要：

1. 兩個 ruleset 的逐規則結果，與 CR-006 PR #31 的 suite 4869407317 **結構完全相同**：規則一（24629805 `main-required-checks`）的 required_status_checks、non_fast_forward、deletion 全 **pass**；規則二（24629854 `main-pr-review`）僅 **pull_request fail**（原文 `New changes require approval from someone other than the last pusher.`），其 non_fast_forward、deletion 為 pass。
2. bypass 來源可以對上：僅 24629854 設有 bypass actor——`actor_type=RepositoryRole`、`actor_id=5`（repository admin）、`bypass_mode=pull_request`。24629805 的 `bypass_actors` 為空，且三條規則都 pass，**四項 required checks 沒有被 bypass**。
3. 操作者是倉庫擁有者帳號 `444112029012`（id 144210461，顯示名 YSW），與 suite 4869407317 的 actor 相同；合併方式是 GitHub 產生的一般 merge commit（兩個 parent），不是 force-push。
4. 已審 head 與進 main 的樹內容一致（見 §2.2）。審查部「可合併」留言（issue comment `7301679868`）寫於 13:21:07，早於合併 13:23:50，並綁定 head `97033905…`、base `00fedc2d…`、run `46577913581`。PR 上沒有 GitHub review／approve（`pulls/38/reviews` 為空），這正是 pull_request 規則失敗、因而走 admin bypass 的原因，與單人專案、無第二位 GitHub 人類審查者的既定前提相符。
5. main push run 46582647201 的四項 required check（secrets-gitleaks、sast-gosec、sca-govulncheck、unit-test）皆 success，`head_sha` 為 merge commit。

**不建議**把這次當成必須重新「接受 RR-011」的新風險決策。RR-011 在 D-17 已作為**通則**接受（維持中風險），複審條件是「G5 前，或改為多人審查時」，沒有寫每次合併都要再接受一次風險本身。D-17 裡「追認 #24 以 admin bypass 合併」是對**當時那一次** #24 的追認；之後同類的 PR #31 是以 D-22「已合併」登記，沒有再做一次 RR-011 接受。

**建議**：這次比照 D-22 **登記**即可，不必開新的風險接受拍板，也**不必**為每一次同類 bypass 再做一次「接受 RR-011」。若使用者希望決策紀錄的證據欄也有一句本人「合併了」（#31、#33 有此慣例），可以補記；平台的 `merged_by` 與 rule suite actor 已能證明是該帳號於 13:23:50 親自合併。本輪審查部**沒有**用 ReadTranscript 核實聊天裡的合併口頭確認。

**不建議**僅因本次又發生一次相同模式，就將 RR-011 升等或另開 SCR 調整 ruleset。這是已接受殘餘風險在單人專案下的預期重複。SCR-042 依 D-17 維持不關（人工核對 head 仍要做，這次已做）。發生次數建議在下次文件 PR 寫入 RR-011 備註（至少 #24、#31、本次 #38；若尚有其他同類一併列入），供 G5 重評使用。

---

## 2. 自行核實

Grok 轉述只作對照；下列均由審查部本輪以 `gh api`／`git ls-remote` 重取或重算。

### 2.1 Rule suite 5475434888 與 4869407317

兩份官方 JSON 自 `GET /repos/444112029012/short-url/rulesets/rule-suites/{id}` 取得。本次 suite 本機 sha256 **`89846eedc5daec29bfe06460a6caae9b2826b556adf9e0dbbdef6c285b032060`**，與品保 `evidence-merge/rule-suite-5475434888.json` **位元組相同**。對照 suite sha256 `c80750beaf14b71191d7d0cfed09cc3c360c0b3745cd96e8a65d24df02b6cfdc`。

共同項：`actor_id=144210461`、`actor_name=444112029012`、`result=bypass`、`ref=refs/heads/main`、倉庫 `short-url`（id 1408212661）。六條 `rule_evaluations` 在 ruleset id／名稱、enforcement=active、rule_type、result、以及唯一的 fail `details` 上 **完全相同**（正規化比對相等）。相異處只有 suite id、pushed_at、before_sha、after_sha。

現行 ruleset（本輪 `GET /repos/…/rulesets/{id}`，與品保 QA-13 所稱與快照 A 位元組相同之結論相容，審查部本任務未重做快照 A 的 `cmp`）：

- 24629805 `main-required-checks`：`bypass_actors=[]`；required contexts 為 sca-govulncheck、sast-gosec、secrets-gitleaks、unit-test；`strict_required_status_checks_policy=true`。
- 24629854 `main-pr-review`：`required_approving_review_count=1`、`require_last_push_approval=true`、`dismiss_stale_reviews_on_push=true`；bypass 僅 RepositoryRole 5、模式 `pull_request`。

因此 suite 層級的 `bypass`，是規則二的 pull_request 未獲「最後推送者以外的人核准」被 admin 以允許的 PR 合併路徑略過；**不是**略過四項檢查，也不是 force-push。

### 2.2 merge commit、樹、main

- commit message：`Merge pull request #38 from 444112029012/ci/CR-007-go-1.27.4`。author 時間 2026-12-01T05:23:49Z（13:23:49 Asia/Taipei）；committer 為 GitHub。
- parents 確為 `00fedc2d…` 與 `97033905…`。
- tree 與已審 head 相同（`3f7ac34d…`）；`compare 97033905...90e55d61`：ahead_by 1、files 0。
- `git ls-remote` 的 `refs/heads/main` 指向 `90e55d61…`。

### 2.3 品保書面

路徑：`/workspace/rebuild/cr-007-qa/QA-CR007-merge-90e55d61-run46582647201-2026-12-01.md`

- 審查部自算 sha256 **`addf72038eebdd2df4553db951fc7cbfbb07b35bd9bb04fb6a1d247dbc5b767d`**（git blob `611159058a71a76372cf11e8eedcfe5b8855f6d6`，兩者分開記）。與轉述對照值相符。
- 作者／負責角色：品保部；狀態「品保出具」。綁定 merge `90e55d61…` 與 run 46582647201。
- 結論：除 QA-15（本判定）與 QA-17（待 PR #37 同步）外全部通過，沒有缺陷。QA-15 只記錄 bypass，交審查部判定、最終由使用者決定。品保亦記錄：PR 無 review、規則一全 pass、規則二 pull_request fail、bypass actor 為 RepositoryRole 5、D-09 人工核對第二 parent＝已驗證 head。審查部本輪重查結果與之相符。

### 2.4 安全部 17 號

路徑：`/workspace/projects/short-url/docs/06-security/evidence/main-90e55d61/17-security-written-conclusion-CR-007-post-merge.md`

- 審查部自算 sha256 **`7e52c0032a140cd3aa8cf8fdef09187fd4cab0b028f4e3a697bb2e5547cb0d2f`**（git blob `625cc955d4f9b0a957d8606b8d936d5328429930`）。與轉述對照值相符。
- 出具：安全部；時間 2026-12-01 13:31:06 Asia/Taipei。綁定同一 merge 與 run。目錄 `SHA256SUMS` sha256 `1a8d67c3886e6426e6e7e436374e94a93d3385b6055b2fc67062bb2af9546851`，本輪 `-c` OK；`SHA256SUMS.addendum`（含 18 號）sha256 `5be55f8d22cef7d797bac768a58aceb28fe61c886f9a4bfb45d6a4b15d7829a3`，本輪 `-c` OK。
- 17 號處理合併後 S3／L 判準與後續項（S4 金絲雀、S8／PR #37 等），**不是** QA-15 bypass 的判定機關。S3 寫 PASS；當時 L7 因未下載 artifact 為待證（後有 18 號增補，本任務不另判 L7）。17 號未提出須因 bypass 而回滾或阻擋的安全必改。

### 2.5 main push run 四項檢查

run 46582647201：四項 required check 皆 success，`head_sha` 皆為 `90e55d61…`：

| job | check-run id | 完成（來源為 UTC，下為 Asia/Taipei） |
|---|---|---|
| secrets-gitleaks | 142420762965 | 13:24:02 |
| sca-govulncheck | 142420763299 | 13:24:41 |
| unit-test | 142420763324 | 13:25:15 |
| sast-gosec | 142420763246 | 13:25:57 |

另有 `update-go_modules-graph`（142420789416）success，非 ruleset 所需四項。

---

## 3. D-17、RR-011 原文與本次是否落在已接受範圍

原文取自 **main `90e55d61`（與 base `00fedc2d` 位元組相同，本 merge 未改這兩檔）**：

- 決策紀錄 sha256 `2e4a38bdc3f11022ffa5139a7da8410223a79dc6f4f769f711ee435e4641270c`
- 殘餘風險表 `docs/06-security/05-residual-risk-register-v0.1.md` sha256 `a207a86d67bf834eabb006660705a6684698cb85e8a15fed22feab3918dee30b`

（工作副本 `/workspace/projects/short-url/docs/99-changelog/decision-log.md` 只到 D-16，不是 main 現行檔；本判定不以該副本為準。）

### 3.1 D-17（2026-10-22 16:35 Asia/Taipei）

事項：「G4 整體退回單 R4：#24 bypass 追認、RR-011、SCR-042、文件 PR」

決定：**追認／接受**，並列出四句：「追認 #24 以 admin bypass 合併」「接受 RR-011 維持中風險」「SCR-042 維持不關」「同意由你開文件 PR 收證據」。決策者王昱殊；證據為 widget t271s1068 與 G4 送審 v0.2 §9。

這四句功能不同：第一句是對 **#24 那一次**合併的追認；第二句是對 RR-011 **通則**接受（維持中風險）；第三句是補償控制 SCR-042（人工核 head）不關閉。

### 3.2 RR-011

- 等級：**4 中**；狀態：**已接受（D-17）**。
- 風險內容：單人帳號以 admin bypass（RepositoryRole 5、`pull_request` 模式）合併時會跳過核准規則，stale-approval 實際不生效；合併的 head 是否即審查過的 head，只能靠人工核對。
- 補償控制：D-09 合併前人工核對 head SHA 與安全部、審查部書面綁定的 SHA；**四項 required checks 無 bypass**；每個 PR 由安全部出具綁 head 的書面確認。
- 接受者：王昱殊（D-17，2026-10-22 16:35 UTC+8）。
- 重新評估： **G5 前，或改為多人審查時**。未寫發生次數上限，也未要求每次再接受風險。

相關、且仍有效的補償流程：D-09（使用者本人合併；總協調確認 PR 上已有審查部「可合併」才通知可以合併）；RR-006（規則一無 bypass，僅規則二允許 admin、僅限 PR）。D-12 曾把「審查部用使用者 GitHub 帳號留可合併」限於當時一批 PR；其後 #31、#33 等已沿用同一作法，本次留言同樣以帳號 `444112029012` 發出，這是單人專案下「可合併留言代替 GitHub review」的既成作法，也是規則二會 fail 的直接原因。

### 3.3 本次是否落在範圍內

| 已接受前提／補償控制 | 本次 |
|---|---|
| 單人專案、無第二位 GitHub 人類審查者 | 是；reviews 為空 |
| admin bypass、RepositoryRole 5、模式 pull_request | 是；與 ruleset 設定及 suite 結果相符 |
| 規則一（四項檢查）不 bypass | 是；三條規則皆 pass；main push run 四項亦綠 |
| 使用者本人合併 | 是；`merged_by`／suite actor 皆為 `444112029012` |
| 審查部「可合併」留言在合併前、綁已審 head | 是；comment 7301679868 於 13:21:07，綁 head／base／run 46577913581 |
| 人工核對 merge 的 head／樹＝已審書面 | 是；第二 parent 與 tree 皆為 `97033905`／`3f7ac34d` |
| 安全部綁 head 的書面 | 是；14／16 號綁 head `97033905`、run 46577913581；17 號另綁 merge／main push run |
| 與已接受先例同類 | 是；與 4869407317（PR #31／D-22）逐規則相同 |

結論：落在 RR-011 已接受的**通則**範圍，不是 D-17 所追認的 #24 一次性例外之外的新模式。到期／複審條件仍是 G5 前或改為多人審查時；截至本判定日（2026-12-01）兩者都尚未到。

---

## 4. 對 RR-011 的影響與建議（皆為建議，決定權在使用者）

1. **不必重新接受 RR-011，也不必為此升等。** 再多一次相同模式，本身不改變「中風險、已接受、G5 或多人審查時再評」的既有決定。負責：使用者（若不同意本建議，可另作決定）；安全部於 G5 重評時併入發生紀錄。
2. **建議登記、而非新的追認拍板。** 總協調在 `decision-log` 增一列（比照 D-22）：PR #38 已合併、merge `90e55d61…`、suite 5475434888 result=bypass、與 4869407317 同類、審查部本建議為可接受。負責：**總協調**。
3. **RR-011 備註建議補發生次數**（#24、#31、#38，及其他已確認的同類合併），供 G5 重評，不因此先行改等級。負責：**安全部**（下次文件 PR）。
4. **SCR-042 維持不關**（D-17 原句），繼續每次合併前人工核 head。不建議為了「少一次 bypass」而關掉規則二，或在仍是單人專案時強求 GitHub 上的第二位核准者。若日後要減少 bypass，應在 G5 或改為多人審查時另開 SCR 評估（例如第二個審查帳號，或調整 `require_last_push_approval` 的操作方式）。負責：維持現狀——無新 SCR；未來若要改 ruleset，**維運部**提案、**安全部**會簽、**使用者**核准。
5. 後續與本判定分開的既定待辦（不影響本次 bypass 是否可接受）：QA-17／安全部 S8（PR #37 以一般 merge 同步後重驗）；S4 G404 金絲雀須另獲使用者核准，最遲約 2026-12-08 13:23:50（Asia/Taipei）。負責：研發／維運／使用者（依各條原定角色）。

### 需修正／後續登記（M）

這些不是「合併不可接受」或「必須回滾」的必改，而是建議補上的文件動作：

- **PR38-M1｜RR-011／D-17 通則下的發生登記｜決策紀錄與 RR-011 備註尚未載入本次 suite 5475434888／merge 90e55d61｜在 decision-log 登記本次合併與 bypass（比照 D-22）；下次文件 PR 於 RR-011 備註補發生紀錄｜總協調（決策紀錄）；安全部（風險表備註）**

---

## 5. 產出

`/workspace/review-PR38-merge-bypass-2026-12-01.md`（本紀錄；sha256 寫入後另算，與 git blob 分開）。

本紀錄結束。
