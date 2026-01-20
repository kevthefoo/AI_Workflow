# UX Spec — God Mode Template (AI-Controlled)

> 本文件定義「使用者體驗行為規格」，不是美術設計文件。
> 目標：讓 AI **無自由發揮空間**，只能依此文件實作 UI 與互動行為。
> 本文件優先級：低於 PRD / TDD，高於任何視覺設計。
> 若有歧義、缺漏 → AI 必須停下來詢問。

---

## 0. Supreme UX Laws

### 0.1 Non-Creative Rule
- AI **禁止自行設計流程**
- AI **禁止自行新增頁面**
- AI **禁止自行新增互動**
- AI **禁止自行美化**

### 0.2 Behavior First
- UX Spec 定義的是「行為」與「狀態轉換」
- 非顏色、非字型、非動畫

---

## 1. Global UI Rules

### 1.1 Layout Rules
- Mobile first: (true/false)
- Responsive: (true/false)
- Scroll behavior: (infinite / paginated / none)

### 1.2 Accessibility
- All buttons must be keyboard accessible
- All inputs must have labels
- Error messages must be visible text (not only color)

---

## 2. Pages Definition

> 每一頁都必須定義：目的、元件、事件、狀態、錯誤處理

---

## Page: <Page Name>

### Purpose
- 本頁面用於：<describe purpose>

### Route
- URL: /path

### Components

| ID | Type | Required | Description |
|----|------|----------|-------------|
| C1 | TextInput | Yes | Task title |
| C2 | Button | Yes | Submit |

---

### Page States

| State ID | Description |
|----------|-------------|
| S1 | Initial |
| S2 | Loading |
| S3 | Success |
| S4 | Error |
| S5 | Empty |

---

### Events

| Event ID | Trigger | From State | To State | Action |
|----------|--------|------------|----------|--------|
| E1 | Click Submit | S1 | S2 | Call API |
| E2 | API success | S2 | S3 | Render result |
| E3 | API error | S2 | S4 | Show error message |

---

### Error Handling

| Scenario | UI Behavior |
|----------|-------------|
| Network fail | Show message: "Network error" |
| Validation error | Highlight input + message |

---

### Copy (Text Contract)

| Context | Exact Text |
|--------|------------|
| Submit button | "Submit" |
| Error title missing | "Title is required" |

---

## 3. Component Contracts

> 每個元件都必須定義 props、事件、狀態

---

## Component: <Component Name>

### Type
- Button / Input / Modal / List / etc.

### Props

| Name | Type | Required | Description |
|------|------|----------|-------------|
| value | string | Yes | Displayed text |

---

### Events

| Event | Trigger | Output |
|--------|----------|--------|
| onClick | Click | event object |

---

### States

| State | Description |
|--------|-------------|
| default | Normal |
| disabled | Not clickable |
| loading | Spinner shown |

---

## 4. Cross-Page Navigation Rules

| From Page | Event | To Page |
|-----------|-------|----------|
| Login | Success | Dashboard |

---

## 5. Global Error UX

| Error Type | Display Method |
|------------|----------------|
| 400 | Inline message |
| 401 | Redirect to login |
| 500 | Full-page error |

---

## 6. Empty States

| Scenario | UI Behavior |
|----------|-------------|
| No tasks | Show message: "No tasks yet" |

---

## 7. Loading States

| Scenario | UI Behavior |
|----------|-------------|
| Fetching list | Spinner + disable buttons |

---

## 8. UX Acceptance Criteria

> 每個 UX 功能都必須可驗收

### AC-UX-01
Given: User on page X
When: Click submit
Then: Loading state → Success state

---

## 9. UX–PRD Traceability

| PRD ID | UX Element | Page | Component |
|--------|------------|------|-----------|
| FR-01 | Create task | TaskList | C1, C2 |

---

## 10. AI Compliance Checklist

Before output, AI must verify:
- [ ] No new pages added
- [ ] No new interactions added
- [ ] All states implemented
- [ ] All error states handled
- [ ] All copy text matches spec

---

## 11. Notes

- Dark mode: (true/false)
- Animations: (allowed / forbidden)
- Theming: (allowed / forbidden)

---

