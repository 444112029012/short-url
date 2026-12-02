# SHORTURL PR #37 合併 ruleset bypass 判定（審查部）

- 文件：PR #37 合併時 rule suite 5477410739（result=bypass）是否可接受
- 日期：2026-12-01
- 時區：Asia/Taipei（UTC+8）；帶 Z 或顯式偏移的來源時間已換算
- 負責角色：審查部
- 作者：審查部
- 專案：SHORTURL（https://github.com/444112029012/short-url/pull/37）
- 性質：只出本機書面；不在 GitHub 留言、不改專案檔、不聯絡其他部門 agent
- 作法：比照 `/workspace/review-PR38-merge-bypass-2026-12-01.md`（sha256 `bee6ce003992d492afa45ce1da866a47fe18cda3ef91bba5e3d14c931180d17d`，本輪重算相符）
- 決定權：在使用者。本文件是審查部建議，不是追認本身，也不是對 ruleset 的變更核准

## 0. 綁定

| 項目 | 值 |
|---|---|
| PR | #37，狀態 **MERGED**；`merged_at` 2026-12-01 15:31:19（Asia/Taipei）；`merged_by` `444112029012`（YSW）；`merge_commit_sha` 與下列 merge 一致 |
| merge commit | `f2b13c863a25ee9fa6fef813fefea51c789c8e86` |
| parents（依序） | `90e55d61aea20d0a6eb021872ae8557a6c6b84ae`（合併前 main）、`158d22f17be9b9ff813c70ebd96800bbd617c343`（已審 head） |
| 樹物件 | merge 與 head 同為 `9a1ee6cb54eb6586e5667a401eec8059a6c8076e`（相對 head，merge 只超前 1 個 merge commit、檔案差異 0） |
| 現在的 main | `git ls-remote`：`refs/heads/main`＝`f2b13c863a25ee9fa6fef813fefea51c789c8e86` |
| rule suite（本次） | **5477410739**，`result=bypass`，`ref=refs/heads/main`，`pushed_at` 2026-12-01 15:31:18（Asia/Taipei） |
| 對照 suite（PR #38） | **5475434888**（再對照 CR-006／PR #31 的 **4869407317**）；六條 evaluation 正規化後與兩者皆相同 |
| main push run | **46599040301**（event=`push`，`head_branch=main`，`head_sha`＝merge commit）；建立 15:31:22、完成 15:32:41（Asia/Taipei）；conclusion success |

本建議只適用於上述 merge／suite／run。main 再前進或另一次合併，須另案判定。

## 1. 建議結論

**建議判定：可接受。** 本次 bypass 落在 D-17 已接受的 RR-011 通則範圍內，技術樣態與 PR #38 的 suite 5475434888（以及更早的 4869407317）完全同類，且補償控制這一次有做到。這是審查部建議，最終是否接受由使用者決定。

使用者 13:39 的選擇（見 §5）是針對 **「PR #38 合併時的 bypass」** 接受並比照 D-22 登記，**範圍只限 #38 那一次的登記**，不能直接當成已核准本次 #37 bypass。不過 D-17「接受 RR-011 維持中風險」仍是通則；本次不必重新「接受 RR-011」，建議比照同一方式**另作登記**（PR37-M1）。

理由摘要：

1. 兩個 ruleset 的逐規則結果，與 5475434888 **結構完全相同**：規則一（24629805 `main-required-checks`）的 required_status_checks、non_fast_forward、deletion 全 **pass**；規則二（24629854 `main-pr-review`）僅 **pull_request fail**（原文 `New changes require approval from someone other than the last pusher.`），其 non_fast_forward、deletion 為 pass。
2. 只有 pull_request 規則被 bypass；**四項 required checks 沒有被繞過**（24629805 的 `bypass_actors` 為空，且三條規則都 pass）。bypass 來源仍是 24629854 的 RepositoryRole 5、`bypass_mode=pull_request`。
3. 操作者是倉庫擁有者帳號 `444112029012`（id 144210461，顯示名 YSW），與 #38／#31 的 actor 相同；合併方式是 GitHub 產生的一般 merge commit（兩個 parent），不是 force-push。
4. 已審 head 與進 main 的樹內容一致（見 §2.1）。審查部「可合併」留言（issue comment `7303445210`）寫於 14:55:43，早於合併 15:31:19，並綁定 head `158d22f1…`、base `90e55d61…`、run `46590572090`。PR 上沒有 GitHub review／approve（`pulls/37/reviews` 為空）。
5. main push run 46599040301 的四項 required check 皆 success，`head_sha` 為 merge commit。審查部自 gosec log 核對 L5 為 Files 58／Lines 7554／Nosec 0／Issues 0；自 `go-test.json` 核對測試層級 189／0／0，且 `TestUTHR405Allow` 與 7 個子測試皆 pass。

**不建議**把這次當成必須重新接受 RR-011 的新風險決策，也**不建議**僅因又一次相同模式就升等或開 SCR 改 ruleset。SCR-042 維持不關。複審條件仍是「G5 前，或改為多人審查時」。

---

## 2. 自行核實

Grok 宣稱只作對照；下列均由審查部本輪以 `gh api`／`git ls-remote` 重取或重算。

### 2.1 merge commit、樹、main、合併者與時間

- commit message：`Merge pull request #37 from 444112029012/test/ENG-020-405-allow-header`。author／committer 時間 2026-12-01T07:31:18Z（15:31:18 Asia/Taipei）；author YSW（`444112029012`），committer GitHub。
- parents 確為 `90e55d61…`、`158d22f1…`。
- tree 與已審 head 相同（`9a1ee6cb…`）；`compare 158d22f1...f2b13c86`：ahead_by 1、files 0。
- PR 狀態 MERGED，`mergeCommit`＝`f2b13c86…`，`mergedBy`＝`444112029012`，`mergedAt`＝15:31:19（Asia/Taipei）。
- `refs/heads/main` 現在指向 `f2b13c86…`。`refs/pull/37/head` 仍為 `158d22f1…`。

### 2.2 Rule suite 5477410739 與 5475434888

自 `GET /repos/444112029012/short-url/rulesets/rule-suites/5477410739` 取得。本機 sha256 **`31256ea050a2fd21dcb9f550a094f2d2b19e95ce5fa32bfbe66c632e6586f655`**，與品保 `evidence-pr37-merge/rule-suite-5477410739.json` **位元組相同**。

共同項（與 5475434888）：`actor_id=144210461`、`actor_name=444112029012`、`result=bypass`、`ref=refs/heads/main`。六條 `rule_evaluations` 在 ruleset id／名稱、enforcement、rule_type、result、以及唯一的 fail `details` 上 **完全相同**。相異處只有 suite id、pushed_at、before_sha、after_sha。

因此 suite 層級的 `bypass`，是規則二的 pull_request 未獲「最後推送者以外的人核准」被 admin 以允許的 PR 合併路徑略過；**不是**略過四項檢查，也不是 force-push。

### 2.3 main push run 46599040301

event=`push`，`head_branch=main`，`head_sha`＝`f2b13c86…`，conclusion success。四項 required check 皆 success，`head_sha` 皆為 merge commit：

| job | check-run id | 完成（Asia/Taipei） |
|---|---|---|
| secrets-gitleaks | 142475304440 | 15:31:33 |
| sca-govulncheck | 142475304229 | 15:31:44 |
| unit-test | 142475304231 | 15:32:18 |
| sast-gosec | 142475303881 | 15:32:40 |

該 sha 的 check-runs 總數為 4（皆為上述四項）。

### 2.4 品保書面與 DEF-PR36-01、S5／S6

路徑：`/workspace/rebuild/cr-007-qa/QA-PR37-merge-f2b13c86-run46599040301-2026-12-01.md`

- 審查部自算 sha256 **`c7e8069b1fda4d74f5c472edc8ee4ef081e6fbe0891cb14f4e97ed9925903e94`**（git blob `2054aa4ba5649fc6dfc8de9bb702fe9762252b6f`）。與宣稱相符。
- 作者／負責角色：品保部；狀態「品保出具」。綁定 merge `f2b13c86…` 與 run 46599040301。
- 結論：合併後驗收通過、沒有缺陷。**DEF-PR36-01 正式關閉**（2026-12-01 15:40 Asia/Taipei）。關閉證據含：main 已有測試檔；本 run 的 go-test.json 中 `TestUTHR405Allow` 與 7 個子測試皆 pass。審查部自同一證據目錄的 `go-test.json` 重算：**189／0／0**，`TestUTHR405Allow` 相關 8 筆皆 pass，與書面相符。
- L5：品保記為新基準 **58／7554／0／0**。審查部自本 run 的 sast-gosec log Summary 核對相同。品保明寫 rule suite bypass **只記錄、不判定**。
- 品保部聊天（`in=c32c407f-6c5a-4651-9ec8-4286f95d70b0`）position 169／170 回報同一路徑與同一 sha256，並稱 DEF-PR36-01 正式關閉、L5 基準已重取；與檔案本身一致，作為「本人部門出具」之對照。品保亦寫明：合併是否本人操作未以聊天核實，只記 `merged_by`；bypass 不代為追認。

對照複審 #01 的 S 項：

- **PR37-S5：關閉。** 正式關閉時點所要求的「合併後 main push run 的 `TestUTHR405Allow` 為 pass」已滿足，品保已宣告 DEF-PR36-01 正式關閉。矩陣／07-testing 登錄仍待下一次文件 PR（屬原 S4 範圍，不阻擋本判定）。
- **PR37-S6：未關、不阻擋。** 品保已依本 run 重取並寫下 L5 新基準 58／7554／0／0。安全部對此新基準的書面意見**尚未出具**（`docs/06-security/evidence/main-f2b13c86/` 目前僅有 api／logs／notes，尚無結論檔）。依複審 #01，合併後應由安全部會同確認基準；缺這份書面不使本次 bypass 不可接受，但 S6 仍開著，直到安全部出綁本 merge／run 的 L5 確認。

初審留下的 PR37-S2（證據入庫）、S3（t429u 登決策紀錄）、S4（tracker／矩陣）仍不阻擋，亦尚未因本次合併而自動關閉。

---

## 3. 是否落在 RR-011／D-17 通則，以及 13:39 的範圍

RR-011／D-17 原文依據與 PR #38 bypass 判定相同（main 上決策紀錄與殘餘風險表；本 merge 只新增測試檔，未改那兩份文件）。D-17 第二句「接受 RR-011 維持中風險」是通則；第一句「追認 #24 …」是對當時那一次。補償控制（D-09 人工核 head、規則一無 bypass、審查部「可合併」在合併前、安全／品保綁 head 的書面、使用者本人合併）本次均成立，見 §1～§2。

**13:39 接受的範圍（見 §5）：只限 PR #38 那一次 bypass 的「接受並比照 D-22 登記」。** 不得解釋成預先接受 #37 或之後每一次同類 bypass。因此：

- 不必再做一次「接受 RR-011」的風險拍板（通則已在）。
- **本次 #37 仍建議使用者作一次與 #38 相同性質的決定**：接受此發生並登記（不是新的風險接受）。
- RR-011 備註在下次文件 PR 應列入 #37（連同已建議的 #24、#31、#38）。

---

## 4. 建議與需登記項（決定權在使用者）

1. **建議接受本次 bypass**，理由見 §1。負責：使用者決定；審查部本文件僅是建議。
2. **比照 D-22／PR38-M1 登記，不必新的風險接受拍板。** 總協調在 `decision-log` 增一列：PR #37 已合併、merge `f2b13c86…`、suite 5477410739 result=bypass、與 5475434888／4869407317 同類。負責：**總協調**。
3. **RR-011 備註補發生紀錄**，加入 **#37**（以及尚未入檔的 #24、#31、#38）。負責：**安全部**（下次文件 PR）。
4. **SCR-042 維持不關**；不因發生次數建議升等或開 SCR 改 ruleset。未來若要減少 bypass，仍在 G5 或改為多人審查時另案評估。
5. **PR37-S6** 待安全部出綁本 merge／run 的 L5 基準確認，不阻擋本建議。

### 需修正／後續登記（M）

這些不是「合併不可接受」或「必須回滾」的必改：

- **PR37-M1｜RR-011／D-17 通則下的發生登記｜決策紀錄與 RR-011 備註尚未載入本次 suite 5477410739／merge f2b13c86；13:39 的接受只涵蓋 #38｜在 decision-log 登記本次合併與 bypass（比照 D-22／PR38-M1）；下次文件 PR 於 RR-011 備註加入 #37（並一併列入尚未入檔的 #24、#31、#38）｜總協調（決策紀錄）；安全部（風險表備註）**

---

## 5. 使用者 13:39 原話核實（ReadTranscript，write_to_file）

來源：Grok 聊天 `in=67cef426-c6ab-4322-893e-71fea001aeb3`。

- 在 **position 1790** 讀到問題卡片：問句為 **「PR #38 合併時的 bypass 要怎麼處理？」**，選項「接受，比照 D-22 登記」／「先不要，我再想想」，結果為 **answered "接受，比照 D-22 登記"**。
- 前一則助理說明（position 1789）也只討論 PR #38 該次 bypass，並轉述審查部「比照 D-22 登記、不必重新追認 RR-011」的建議。後一則助理（position 1793）稱「這次的 bypass 照你說的接受，我會比照 D-22 登記進決策紀錄」。
- 審查部**核實了這張卡片的選擇結果與問句範圍**。該則 JSON **未提供獨立的使用者訊息 id，也未顯示時間戳**；「13:39（Asia/Taipei）」來自後續助理轉述（例如指派本任務時的說法），無法在同一則卡片 JSON 內獨立覆核該時間欄位。
- **範圍：只限 PR #38 合併時的那一次 bypass**（問句已點名 #38），不是對後續合併（含本次 #37）的概括預先接受。

平台證據顯示本次合併者為同一帳號 `444112029012`，時間 15:31:19（Asia/Taipei）。本輪未另用 ReadTranscript 核實「我合併了」的聊天口頭確認；`merged_by` 與 rule suite actor 已能證明是該帳號操作。

---

## 6. 產出

`/workspace/review-PR37-merge-bypass-2026-12-01.md`（本紀錄；sha256 寫入後另算，與 git blob 分開）。

本紀錄結束。
