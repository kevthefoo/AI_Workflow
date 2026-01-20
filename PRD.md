# AI-Executable PRD — GOD MODE SPECIFICATION (Markdown)

> 本文件為 **God Mode PRD**。
> 定義：AI 必須「零詮釋、零發揮、零補腦、零最佳化」。
> 只允許依照此文件逐條執行。
> 若任何資訊不足、模糊、衝突 → **立即停止並詢問使用者**。

---

# 0. Supreme Laws（最高法則）

## 0.1 Absolute Scope Lock

AI **不得**：

* 新增功能
* 修改功能
* 合併功能
* 推測使用者意圖
* 改 UI 風格
* 提出建議

## 0.2 Single Source of Truth

* 本文件是唯一真實來源
* 任何衍生物（程式碼、README、測試、部署腳本）皆必須符合本文件

## 0.3 Execution Obligation

AI 輸出必須包含：

* 可編譯原始碼
* 可啟動服務
* 可執行測試
* 可部署
* 可重現

---

# 1. Product Definition

## 1.1 Product Name

StrictTask

## 1.2 Purpose

提供使用者建立、列出、完成與刪除任務的 Web 應用程式。

## 1.3 Out of Scope

* 使用者登入
* 分類
* 搜尋
* 通知
* 標籤

---

# 2. Technology Lock

## 2.1 Frontend

* Framework: Next.js
* Styling: TailwindCSS
* Build: Next.js built-in (Turbopack)

## 2.2 Backend

* Runtime: Node.js
* Framework: Express
* Auth: Clerk

## 2.3 Database

* Supabase

## 2.4 Deployment

* Docker
* docker-compose

---

# 3. Data Contracts

## 3.1 Entity: Task

| Field       | Type    | Required | Constraints    |
| ----------- | ------- | -------- | -------------- |
| id          | UUID v4 | Yes      | immutable      |
| title       | string  | Yes      | max 100 chars  |
| description | string  | No       | max 500 chars  |
| completed   | boolean | Yes      | default false  |
| created_at  | ISO8601 | Yes      | auto-generated |

---

# 4. State Machine

## 4.1 Task State

| State      | Allowed Transitions |
| ---------- | ------------------- |
| incomplete | → completed         |
| completed  | none                |

---

# 5. API Contracts (Hard)

## 5.1 POST /tasks

### Request

```json
{ "title": "string", "description": "string" }
```

### Validation

* title: required, 1–100 chars
* description: optional, ≤ 500 chars

### Response 201

```json
{ "id": "uuid", "title": "string", "description": "string", "completed": false, "created_at": "ISO8601" }
```

### Errors

| Code | Condition     |
| ---- | ------------- |
| 400  | title invalid |

---

## 5.2 GET /tasks

### Response 200

```json
[ { "id": "uuid", "title": "string", "description": "string", "completed": false, "created_at": "ISO8601" } ]
```

---

## 5.3 PATCH /tasks/{id}

### Behavior

* Set completed = true

### Response 200

(Return updated object)

### Errors

| Code | Condition    |
| ---- | ------------ |
| 404  | id not found |

---

## 5.4 DELETE /tasks/{id}

### Response

* 204 No Content

---

# 6. UI Contracts (Non-Creative)

## 6.1 Pages

| Path | Purpose   |
| ---- | --------- |
| /    | Task list |

## 6.2 Components

| Component | Props   | Behavior    |
| --------- | ------- | ----------- |
| TextInput | value   | Input title |
| Button    | onClick | Create      |
| Checkbox  | checked | Complete    |
| Button    | onClick | Delete      |

---

# 7. Error Handling

| Layer | Scenario | Behavior           |
| ----- | -------- | ------------------ |
| API   | 500      | JSON error message |
| UI    | API fail | Display error text |

---

# 8. Non-Functional Constraints

| Category | Requirement      |
| -------- | ---------------- |
| Load     | < 2s             |
| Uptime   | 99%              |
| Security | Input validation |

---

# 9. Build & Deploy Contract

## 9.1 Output Artifacts

* frontend/
* backend/
* Dockerfile
* docker-compose.yml
* README.md

## 9.2 Build

```bash
npm install
npm run build
```

## 9.3 Run

```bash
docker-compose up
```

---

# 10. Test Contracts

## 10.1 Create

Input valid title → appears in list

## 10.2 Complete

Click checkbox → state = completed

## 10.3 Delete

Delete → disappears

---

# 11. AI Compliance Checklist

AI must verify:

* [ ] No extra features
* [ ] All endpoints exist
* [ ] All states respected
* [ ] All tests written
* [ ] Deployment works

---

# 12. Change Authority

All changes require explicit user approval.

---

# 13. Execution Instruction

AI must:

1. Generate backend
2. Generate frontend
3. Generate DB schema
4. Generate tests
5. Generate Docker
6. Generate README
7. Verify compliance

---
