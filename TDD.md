# TDD Specification — Standard (AI-Controlled)

> 目的：把 PRD 轉成「可執行的驗收標準」。
> 原則：測試不通 = 需求沒達成。沒有需求 = 不准寫測試（避免測試變相新增功能）。

---

## 0. Supreme TDD Rules

### 0.1 Scope Lock (與 PRD 同步)
- 測試只能覆蓋 PRD 明確定義的行為
- 禁止新增 PRD 未定義的端點 / 欄位 / UI 行為
- 若需要新增測試案例才能完成：必須先詢問使用者批准

### 0.2 Red-Green-Refactor Workflow
1. **Red**：先寫測試，確認測試失敗
2. **Green**：寫最小實作讓測試通過
3. **Refactor**：重構，但不得改變外部行為（測試必須保持通過）

### 0.3 Definition of Done (DoD)
任一功能完成必須同時滿足：
- [ ] Contract tests 100% 通過
- [ ] Integration tests 通過
- [ ] Coverage（後端）最低門檻：Statements ≥ 80%，Branches ≥ 70%
- [ ] CI 可跑完測試（本機與容器內皆可）

---

## 1. Test Strategy (分層測試)

### 1.1 Contract Tests (必做，最高優先)
目標：鎖死 API 合約（status code / JSON shape / error cases）

### 1.2 Integration Tests (必做)
目標：API + DB 真實串接可運作（SQLite）

### 1.3 UI Tests (選做)
目標：UI 是否能呼叫 API、渲染列表、更新狀態

---

## 2. Standard Directory Layout

```
backend/
  src/
  tests/
    contract/
    integration/
  jest.config.js
```

---

## 3. Error Contract

```json
{ "error": "string", "code": "string" }
```

---

## 4. Change Control

- 新增任何 test case 視同新增需求
- 必須先更新 PRD，再更新 TDD

---

## 5. Compliance Checklist

- [ ] 不新增功能
- [ ] 所有測試通過
- [ ] PRD 與 TDD 一致
