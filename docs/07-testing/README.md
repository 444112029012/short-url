---
文件：07-testing 章節索引
版本：v0.9
狀態：審查中
負責角色：品保部
最後更新：2026-12-01（Asia/Taipei，UTC+8）
專案代號：SHORTURL
---

# 07 測試與品保｜章節索引

| 文件 | 版本 | 狀態 | 說明 |
|---|---|---|---|
| [01-requirements-testability-review-v0.1.md](./01-requirements-testability-review-v0.1.md) | v0.1 | 審查中 | G1：REQ／NFR 逐條可測確認 |
| [02-traceability-matrix-v0.1.md](./02-traceability-matrix-v0.1.md) | **v0.7** | 審查中 | 追溯矩陣現行版（v0.7：§7 新基準 main f2b13c86、189 PASS、UT-HR-405-ALLOW；§7.1 加 #36～#38；§7.2 DEF-PR36-01 關閉；§8 加 PR #36 chi v5.4.0（PR #36 品保條件 C2）、CR-007；sha256 `dead907f5f7478d9e13a60ef948543cbd87fd69786f9fb28053d4d1922b8c073`） |
| [02-traceability-matrix-v0.6-snapshot.md](./02-traceability-matrix-v0.6-snapshot.md) | v0.6 | 快照 | 追溯矩陣 v0.6 原文（依 D-25 存快照，凍結不改；sha256 `e347b79337d82f4850ca20267d9024434f30fb2057729d75a4570e2a54b3ad7b`） |
| [03-gate-G1-qa-precheck-v0.1.md](./03-gate-G1-qa-precheck-v0.1.md) | v0.1.1 | 審查中 | 品保 G1 書面前置結論 |
| [04-design-testability-review-v0.1.md](./04-design-testability-review-v0.1.md) | v0.1.1 | 審查中 | G2 設計可測性審查（R1 已關） |
| [05-gate-G2-qa-precheck-v0.1.md](./05-gate-G2-qa-precheck-v0.1.md) | v0.1.1 | 審查中 | G2 品保前置（可送審；G2-QA-R1 已關） |
| [06-test-strategy-v0.1.md](./06-test-strategy-v0.1.md) | **v0.1** | 審查中 | **G3**：測試策略（金字塔、範圍、工具、NFR／SEC） |
| [07-test-cases-v0.1.md](./07-test-cases-v0.1.md) | **v0.3** | 審查中 | 測試案例目錄現行版（v0.3：§2 新增 UT-HR-405-ALLOW、§2.1 細分 7 子測試，追溯 DEF-PR36-01（已關閉）；v0.2：§5.1 E2E-05 細分、CHK-ENG-022；sha256 `9847969b0318fddc4603bc055418f6624cdc1ba29f07120772c4295ad7548a7d`） |
| [07-test-cases-v0.2-snapshot.md](./07-test-cases-v0.2-snapshot.md) | v0.2 | 快照 | 測試案例目錄 v0.2 原文（依 D-25 存快照，凍結不改；sha256 `ef8ed11d6e8324b3d52a5cb6d597b12b13c6e0896730dd7ef458672978f098e5`） |
| [08-definition-of-done-v0.1.md](./08-definition-of-done-v0.1.md) | **v0.1** | 審查中 | **G3**：Definition of Done |
| [09-dev-task-acceptance-map-v0.1.md](./09-dev-task-acceptance-map-v0.1.md) | **v0.3** | 審查中 | 研發任務↔驗收 TC（v0.3：ENG-022／CR-003 AC-022-1～6；T-SEC-01 改指 E2E-05-01～11） |
| [10-gate-G3-qa-precheck-v0.1.md](./10-gate-G3-qa-precheck-v0.1.md) | **v0.1** | 審查中 | **G3**：測試策略與 DoD 前置結論（**可送審**） |
| [11-s6-eng011-disposition-v0.1.md](./11-s6-eng011-disposition-v0.1.md) | v0.1 | 審查中 | **G4 S6**：PR #18 TestENG011_* 19 項處置（11 納入、8 合併、0 不納入）；E2E-05 最終處置 |
| [12-gate-G4-qa-precheck-v0.1.md](./12-gate-G4-qa-precheck-v0.1.md) | v0.1 | 審查中 | **G4**：#13～#20 品保前置（**有條件可送審**；R1～R2） |
| `evidence/` | — | — | 實跑輸出與查證紀錄：2026-10-22 全量測試、TestENG011（S6）、PR #26（cover／env／gh-ci／gh-pr／mutation／race／vet／ct-run）、G4 整體 f646（cover／ct／env／race／test／vet），共 16 檔；v0.7 新增 `evidence/cr-006/` 四集（A-pre-push-ruleset 9 檔、B-pr31-826d5d34 33 檔、C-pr31-47475638 32 檔、D-post-merge 27 檔，各附 SHA256SUMS：`594ac3c7…c152`、`eff8f2e6…f9a9`、`1af3cf98…1dab`、`efe052ca…344e`）；v0.9 新增 `evidence/cr-007/` 六集（00-qa-written 6 檔、A-baseline 27 檔、B-pr38-head-97033905 24 檔、C-cr007-merge-90e55d61 26 檔、D-pr37-r1-head-158d22f1 28 檔、E-pr37-merge-f2b13c86 25 檔，各附 SHA256SUMS：`b5e25eba…d6bd`、`3095eb96…383c`、`9b4f42ee…12cd`、`8d0e35de…90c8`、`4df91a9b…80ad`、`38847503…b5b0`）與 `evidence/pr36-c2fe8e72/`（PR #36 品保書面＋證據 46 檔，SHA256SUMS `c59689a3…baff`） |

### G4 與 CR 文件（13～22 號）

檔名維持 `-v0.1` 後綴，版本以檔內「版本」欄為準；13～20 號 sha256 為 2026-10-27 17:10（UTC+8）本機重算值，21 號為 2026-11-03 本機重算值，22 號為 2026-12-01 本機重算值。22 號起依 D-25：同一檔名放最新版，舊版另存 `-vX.Y-snapshot.md`。21 號 v0.1 原件保留；`-v0.2.md` 自 v0.2.1 起為**現行版**，小版就地更新，各小版原文以 commit 中的 blob 追溯（比照 36 號 v0.1.3「現行版＋快照」作法；v0.7 原寫「不再同名就地改版」已不符實際，v0.8 更正）。

| 檔名 | 標題 | 版本 | sha256 |
|---|---|---|---|
| [13-G4-QA-R1-acceptance-PR26-v0.1.md](./13-G4-QA-R1-acceptance-PR26-v0.1.md) | G4-QA-R1 驗收：PR #26 契約測試 CT-* | v0.1.1 | `8f692c33ba5a88ee191b1320f84c5dd9fd1a27981a7c04b2595f1bf3376b4c43` |
| [14-CR-003-qa-confirmation-v0.1.md](./14-CR-003-qa-confirmation-v0.1.md) | CR-003 品保部確認書（CR3-R11 原件） | v0.1 | `3fb5d45727a337d9d9901ed7a5399922457d166b135cba10845b408f68b30ae9` |
| [15-CR-004-R3-qa-impact-row-v0.1.md](./15-CR-004-R3-qa-impact-row-v0.1.md) | CR-004 §6 影響分析｜品保列（回應 CR4-R3） | v0.1 | `4c3684fbfb92ed4463a24cdd4a6d0e14349ce4418bfb7315b440a49f1617ade2` |
| [16-CR-004-R4-qa-opinion-v0.1.md](./16-CR-004-R4-qa-opinion-v0.1.md) | CR-004 品保書面意見（回應 CR4-R4） | v0.1 | `ad44316f22ae5cf8c5b2266141dc2cc6493e6e249e1dcc753ecb9d9ce737495c` |
| [17-CR-004-signoff-2-2-qa-confirmation-v0.1.md](./17-CR-004-signoff-2-2-qa-confirmation-v0.1.md) | CR-004 簽核彙整檔 §2-2 品保確認（CR4-RR02） | v0.1 | `e34b76f793b4f5e874d00880c602687d7f0d8b331116ac7ecc46758674c66587` |
| [18-CR-004-AC6-9-qa-verdict-v0.1.md](./18-CR-004-AC6-9-qa-verdict-v0.1.md) | CR-004 AC-CR004-6～9 與 #24 首測 品保判定 | v0.4 | `543763dad54eb6dd1bbd3b68afcdfa4c80e0b375cfea912fb24a02ef02d61288` |
| [19-G4-overall-qa-conclusion-v0.1.md](./19-G4-overall-qa-conclusion-v0.1.md) | G4 整體品保結論（PR #13～#26）＋G4-QA-R2 處置 | v0.1 | `86606bd3cfb059c52dc1ac9984161d9c8cc879eeeebec9c46795f4d4960b0d70` |
| [20-G4-QA-R2-closure-note-v0.1.md](./20-G4-QA-R2-closure-note-v0.1.md) | G4-QA-R2 處置紀錄（方案 B：經 PR #27、PR #28 進 main） | **v0.2** | `8918b3c958cbd6537b156a69acb813c59554e35c9e08574cec679841708b826f` |
| [21-CR-006-qa-acceptance-v0.1.md](./21-CR-006-qa-acceptance-v0.1.md) | CR-006 品保驗收結論（CI 升 Go 1.27.3；PR #31） | v0.1（已由 v0.2 取代，原件保留） | `8db3190b6ee456c18fc27e13cc09b4ef1006d0040e22347b55b2bcd8501dc19c` |
| [21-CR-006-qa-acceptance-v0.2.md](./21-CR-006-qa-acceptance-v0.2.md) | CR-006 品保驗收結論（現行版；v0.2 起證據改引 repo 路徑） | **v0.2.2** | `45c33ef6ff5e5b5f7d409a2064ecfb76aa5f07b0a55a07ab65876fbfd8b83060`（v0.2 原文 `6becd3f0…`＝commit d523291；v0.2.1 原文 `88af677c…`＝commit e334b13） |
| [22-CR-007-qa-acceptance-v0.1.md](./22-CR-007-qa-acceptance-v0.1.md) | CR-007 品保驗收結論（CI 與 go.mod 升 Go 1.27.4，併 SCR-053；PR #38、PR #37） | **v0.1** | `e21d0b5cd1a612461639d6e08644321b4bf6c4d0531a98c63ef3a6ee6c966f7a` |

註：20 號 v0.2 與本索引 v0.5 為本次修改，尚未進 main（main `36f4717c` 上仍為 20 號 v0.1 `dcc63af8…`、本索引 v0.4 `25c1807b…`），需下一個純文件 PR。本索引無法記錄自身的 sha256。

## 編號覆蓋

- REQ-001～REQ-012：可測審查＋追溯＋**TC 實號**（v0.3）
- NFR-001～NFR-008：追溯＋CHK／TC
- SEC-001～SEC-017：追溯＋關鍵 TC／CHK
- 公開方法：單測計畫覆蓋 **100%**（見案例目錄 §1、矩陣 §4）

## 交接單：品保 CR-007 驗收 → 總協調／審查（v0.9）

- 日期：2026-12-01（UTC+8）；基準 main `f2b13c86`（PR #37 merge，2026-12-01 15:31:19（UTC+8）合併；push run 46599040301）
- 結論：**CR-007 品保驗收 PASS、缺陷 0**（22 號）；DEF-PR36-01 關閉；新基準 L5 58／7554／0／0、L7 189 筆（指紋 `adbb2e22…62ae`）、覆蓋率 80.9%
- 只記錄、不判定：PR #38 合併 rule suite 5475434888、PR #37 合併 rule suite 5477410739 皆為 bypass；審查部建議可接受，decision-log D-30、D-31 記載使用者接受（agent 轉述，品保未直接查證）
- 待辦：本次 07-testing 修改（22 號、矩陣 v0.7 與 v0.6 快照、案例目錄 v0.3 與 v0.2 快照、本索引 v0.9 與 v0.8 快照、`evidence/cr-007/`、`evidence/pr36-c2fe8e72/`）需併入 CR-007 文件 PR 進 main；commit、推送、開 PR 須使用者本人同意

## 交接單（歷史）：品保 G4-QA-R2 結案 → 總協調／審查（v0.5）

- 日期：2026-10-27（UTC+8）；基準 main `36f4717c`（PR #28 merge commit，2026-10-27 12:01:01 UTC+8 合併），並以最新 main `db380a40`（PR #29，docs 無變更）複核
- 查證：PR #28 狀態、merge sha、合併時間、合併方式皆以 gh／GitHub API 唯讀查證（見 20 號 §2）
- 比對：20 號 v0.1 原列 16 缺漏檔＋13 號＋20 號共 18 檔 sha256 全一致；07-testing 全目錄 37／37 一致；main 原列 6 處簡體字已為 0
- 結論：**G4-QA-R2 結案**；DEF-004 main 全數修正（詳見 20 號 v0.2）
- 待辦：20 號 v0.2 與本索引 v0.5 需以純文件 PR 進 main；開 PR／推送須使用者本人同意

## 交接單（歷史）：品保 G4 前置 → 總協調／審查（v0.4）

- 日期：2026-10-22（UTC+8）；基準 main `db51cd5`
- 實跑：`go test ./...` 167 PASS／0 FAIL／0 SKIP；TestENG011 19 PASS；覆蓋 80.9%；`-race` 全綠
- 結論：**有條件可送審**；必改 G4-QA-R1（CT-* 未實作）、G4-QA-R2（07-testing 文件更新進 main）；建議 S1～S7
- S6：已處置，見 11 號文件
- CR-003：ENG-022 驗收對應已加入任務對照 v0.3（CHK-ENG-022），待研發部核准 CR-003

## 交接單（歷史）：品保 G3 前置 → 總協調／審查

- 交出角色 → 接收角色：品保部 → 總協調（並請審查部引用前置結論）
- 日期：2026-10-07（Asia/Taipei）
- 版本：章節索引 v0.3；狀態：審查中
- 對應需求編號：REQ-001～012、NFR-001～008、SEC-001～017
- 已知問題：無 G3-QA 阻擋必改；建議項 G3-QA-S1～S5（環境基線、事件鍵、研發正式 ID、CI 待辦、G2 建議殘句）
- 需要下游注意：審查依 `10-gate-G3-qa-precheck`；實作綠燈與 CI required checks 屬後續舉證；研發任務對照表待正式清單回填
- **結論**：**可送審**；建議總協調送 G3 審查
- 歷史：G1-R1、G2-QA-R1／G2-R1 已關閉；G2 複審通過

## 修訂紀錄

| 版本 | 日期 | 作者 | 摘要 |
|---|---|---|---|
| v0.1 | 2026-10-07 | 品保部 | G1 前置初版 |
| v0.1.1 | 2026-10-07 | 品保部 | G1-R1：追溯納入 SEC-001～015 |
| v0.2 | 2026-10-07 | 品保部 | G2：設計可測、G2 前置、追溯 v0.2 |
| v0.2.1 | 2026-10-07 | 品保部 | 關閉 G2-QA-R1；矩陣 v0.2.1 |
| v0.3 | 2026-10-07 | 品保部 | **G3**：策略／案例／DoD／任務對照／G3 前置；矩陣 v0.3 |
| v0.4 | 2026-10-22 | 品保部 | G4：新增 11（S6）、12（G4 前置）、evidence；矩陣 v0.4、案例 v0.2、任務對照 v0.3（ENG-022）；簡體字修正 |
| v0.5 | 2026-10-27 | 品保部 | 矩陣列改標 v0.5；新增 13～20 號索引列（檔名、標題、版本、sha256）；evidence 列補齊 16 檔；新增 G4-QA-R2 結案交接單（PR #28 merge 36f4717c 查證，依 20 號 v0.2） |
| v0.6 | 2026-11-03 | 品保部 | 矩陣列改標 v0.6（§8 加 CR-005、CR-006）；新增 21 號（CR-006 驗收 PASS、缺陷 0）索引列；v0.5 備份於 `/workspace/tmp-qa-backup/07-testing/README-v0.5.md` |
| v0.7 | 2026-11-03 | 品保部 | 回應 PR33-R4：新增 21 號 v0.2 索引列（新檔名，v0.1 保留）；evidence 列加 `evidence/cr-006/` A～D 四集與 SHA256SUMS |
| v0.8 | 2026-11-03 | 品保部 | 21 號列改為 v0.2.2 與新 sha256（v0.7 仍寫 v0.2／6becd3f0，main e65eeaa3 上已不符）；更正 21 號檔名說明 |
| v0.9 | 2026-12-01 | 品保部 | 依 D-25 舊版存快照 `README-v0.8-snapshot.md`（`1310400f…bd9b`）；矩陣列改 v0.7 並加 v0.6 快照列；案例目錄列改 v0.3（新增 UT-HR-405-ALLOW）並加 v0.2 快照列；新增 22 號（CR-007 驗收 PASS、缺陷 0）索引列；evidence 列加 `evidence/cr-007/` 六集與 `evidence/pr36-c2fe8e72/`；新增 CR-007 交接單 |
