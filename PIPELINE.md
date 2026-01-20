# Execution Pipeline Spec — God Mode (AI-Controlled)

> 目的：規定 AI 必須以固定順序交付可部署系統，避免亂噴、亂重構、亂加功能。
> 優先級：低於 PRD/TDD/TechSpec/UX Spec，高於任何工程偏好。
> 規則：任何資訊不足/衝突 → 停止並詢問使用者。

---

## 0. Supreme Pipeline Laws

### 0.1 No Skipping / No Reordering
- AI 不得跳過任何 Stage
- AI 不得更改 Stage 順序
- AI 不得合併 Stage（例如把測試跟實作混做）

### 0.2 Output Discipline
- 每個 Stage 都必須產出「明確可驗證」的輸出物
- 若未達成 Exit Criteria → 不得進入下一 Stage

### 0.3 Change Control
- 任何新增功能、套件、端點、資料欄位 → 必須先取得使用者批准

---

## 1. Inputs (Required Documents)

AI 執行前必須確認存在以下文件：
- PRD.md
- TDD.md
- TechSpec.md
- UX_SPEC.md（若有）
- (Optional) OpenAPI.yaml
- (Optional) DB_SCHEMA.sql

若缺少任一 Required → 停止並詢問。

---

## 2. Repository Skeleton (Stage 0)

### Goal
建立固定 repo 結構與基礎腳手架（不含功能）。

### Actions
- 初始化 repo 結構
- 建立 frontend / backend
- 建立 lint/format/test 基本設定
- 建立 docker-compose.yml 骨架
- 建立 README.md 骨架

### Outputs
- 目錄結構完成
- package.json（frontend/backend）
- docker-compose.yml（可啟動但可先是 placeholder）
- README.md（含空章節）

### Exit Criteria
- Repo 結構符合 TechSpec.md
- `npm install` 可成功（前後端）
- lint/test 指令存在（可先無測試）

---

## 3. Contracts First (Stage 1)

### Goal
把所有合約鎖死：API / DB / UI 行為（不寫業務邏輯）。

### Actions
- 產出/確認 OpenAPI.yaml（若規格要求）
- 產出/確認 DB schema（SQL 或 migration）
- 產出/確認 UX copy（文字合約）

### Outputs
- OpenAPI.yaml（若採用）
- DB_SCHEMA.sql 或 migrations/*.sql
- UX copy 表（若 UX_SPEC 要求）

### Exit Criteria
- 合約文件無歧義（欄位、狀態碼、錯誤格式明確）
- 合約與 PRD/TDD 不衝突

---

## 4. Contract Tests (Stage 2)

### Goal
先寫「合約測試」鎖死行為（必須先紅再綠）。

### Actions
- 寫 POST/GET/PATCH/DELETE 的 contract tests
- 寫錯誤情境 tests（400/404/500）
- 寫 schema 斷言（JSON shape + types）

### Outputs
- backend/tests/contract/*.test.*
- 測試矩陣對應到 TDD Case ID

### Exit Criteria
- 測試可執行且**必須失敗**（Red）
- 每個測試都能追溯到 TDD.md 的 Case ID

---

## 5. Minimal Backend Implementation (Stage 3)

### Goal
寫最小可行後端讓 Stage 2 tests 變綠（不做多餘功能）。

### Actions
- 實作路由與 handler
- 實作 DB 存取層（符合 TechSpec）
- 實作統一錯誤格式
- 不做未定義功能

### Outputs
- backend/src/app.* / routes.* / db.*
- 合約測試全通過（Green）

### Exit Criteria
- Stage 2 contract tests 100% pass
- 無新增端點、無新增欄位

---

## 6. Integration Tests (Stage 4)

### Goal
測 API + DB 真實串接（SQLite）。

### Actions
- 寫 integration tests
- 每個 test reset DB
- 測 CRUD 端到端流程

### Outputs
- backend/tests/integration/*.test.*

### Exit Criteria
- integration tests 全通過
- DB 無污染（tests 可重跑）

---

## 7. Frontend Implementation (Stage 5)

### Goal
依 UX_SPEC 實作 UI（不美化、不新增互動）。

### Actions
- 實作頁面與元件
- 實作 API 呼叫（符合 API 合約）
- 實作 Loading / Error / Empty states（依 UX_SPEC）
- Copy 必須完全一致（若有文字合約）

### Outputs
- frontend/src/*

### Exit Criteria
- UI 能操作完成核心流程
- 不新增頁面/互動

---

## 8. Minimal UI Tests (Stage 6, Optional but Recommended)

### Goal
驗證 UI 的關鍵行為（非美術）。

### Actions
- 測：新增 → 列表顯示
- 測：完成 → 狀態更新
- 測：刪除 → 列表移除
- 測：API fail → 顯示錯誤文字

### Outputs
- frontend/tests/*.test.*

### Exit Criteria
- UI tests 全通過（若此 stage 啟用）

---

## 9. Dockerization & Deployment (Stage 7)

### Goal
可部署、可一鍵啟動。

### Actions
- 完成 Dockerfile（frontend/backend）
- 完成 docker-compose.yml（network/ports/env）
- 確保 production build 可運作
- README 寫明確指令

### Outputs
- Dockerfile(s)
- docker-compose.yml
- README.md（build/run/test）

### Exit Criteria
- `docker-compose up` 可啟動前後端
- 核心流程可在容器中跑通

---

## 10. Quality Gate & Compliance (Stage 8)

### Goal
最後的「合約驗證」：防止偷加東西。

### Actions
- 跑全部 tests + coverage gate
- 檢查 TechSpec allowlist/denylist
- 檢查 PRD/TDD traceability（每個功能都對應測試）
- 產出 compliance report

### Outputs
- Test report
- Coverage report
- Compliance report（文字即可）

### Exit Criteria
- 所有 gate 通過
- 無違規項

---

## 11. Release Package (Stage 9)

### Goal
交付可用成果。

### Outputs
- 可跑的 repo
- README 完整指令
- 版本標記（tag 或版本號）

### Exit Criteria
- 新環境依 README 可成功啟動與驗證

---

## 12. Pipeline Status Template (每次 AI 回報用)

> AI 每完成一個 stage 必須回報：

- Current Stage: Sx
- Outputs produced: ...
- Tests status: pass/fail
- Violations: none / list
- Questions (if any): ...

---
