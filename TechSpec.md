# TechSpec.md — Implementation Contract (God Mode)

> 目的：鎖定「用什麼技術、哪些套件、哪些版本、哪些規則」來實作。
> 本文件優先級：**高於一般工程習慣**，低於 **PRD.md 的需求範圍**。
> 若 PRD.md 與本文件衝突：必須停下來詢問使用者。

---

## 0. Supreme Laws（最高法則）

### 0.1 Stack Lock
- AI **必須**使用本文件指定的 stack / package / version。
- AI **不得**自行替換框架、升級主版本、引入新架構（例如改成 microservices）。

### 0.2 Package Governance
- AI 只能使用「Allowlist」內的套件。
- 如需新增套件：
  1) 先提出原因、替代方案、風險
  2) 等使用者批准後才能新增

### 0.3 Version Pinning
- 依本文件鎖定 major/minor 版本策略（見 2.1）。
- 任何版本變更必須提出並取得使用者批准。

---

## 1. Target Deliverables（交付物）

必須輸出：
- `frontend/`（可 build）
- `backend/`（可啟動 API）
- `docker-compose.yml`
- `README.md`
- `TechSpec.md`（本文件）
- `PRD.md` + `TDD.md`（若專案採用）

---

## 2. Runtime & Language（執行環境與語言）

### 2.1 Version Policy（版本政策）
- **Lock major**：禁止變更 major 版本（除非使用者同意）
- **Allow patch**：允許 patch 升級（安全修補）

### 2.2 Runtime
- Node.js: **20.x (LTS)**
- npm: **10.x**

### 2.3 Languages
- Backend: **TypeScript 5.x**
- Frontend: **TypeScript 5.x**

---

## 3. Repository Structure（專案結構鎖定）

```
repo/
  frontend/
  backend/
  docker-compose.yml
  README.md
  PRD.md
  TDD.md
  TechSpec.md
```

---

## 4. Frontend Spec（前端）

### 4.1 Framework
- React **18.x**
- Vite **5.x**

### 4.2 Styling
- Plain CSS（或 CSS Modules）
- **禁止**：Tailwind、Material UI、Chakra UI（除非使用者批准）

### 4.3 HTTP Client
- `fetch`（原生）
- **禁止**：axios（除非使用者批准）

### 4.4 Frontend Allowlist
- react
- react-dom
- vite
- typescript

（若需要路由）
- react-router-dom（需使用者批准才可加入）

### 4.5 Frontend Denylist（禁止）
- next
- remix
- gatsby
- redux / mobx（除非使用者批准）
- lodash

---

## 5. Backend Spec（後端）

### 5.1 Framework
- Express **4.x**

### 5.2 API Style
- REST JSON only
- Content-Type: `application/json`

### 5.3 Backend Allowlist
- express
- cors
- uuid
- better-sqlite3（SQLite driver）
- dotenv

### 5.4 Backend Denylist（禁止）
- nestjs
- fastify
- koa
- graphql / apollo
- firebase / supabase

---

## 6. Database Spec（資料庫）

- SQLite
- 檔案位置（建議）：`backend/data/app.db`
- Migration：
  - 允許：簡單 SQL migration 檔（如 `backend/migrations/*.sql`）
  - **禁止**：未經批准的 ORM（例如 Prisma/Sequelize）

---

## 7. Testing Spec（測試）

### 7.1 Test Runner
- Jest

### 7.2 Backend Test Packages Allowlist
- jest
- supertest

### 7.3 Coverage Gate
- Statements ≥ 80%
- Branches ≥ 70%

### 7.4 Testing Denylist
- mocha
- chai
- vitest（除非使用者批准）

---

## 8. Lint & Format（程式碼規範）

### 8.1 Lint
- ESLint

### 8.2 Format
- Prettier

### 8.3 Rules
- 不允許 unused variables
- 不允許 `any`（除非必要且註解說明）

---

## 9. Environment Variables（環境變數）

### 9.1 Backend `.env`
- `PORT`（default: 3000）
- `DB_PATH`（default: ./data/app.db）

### 9.2 Frontend `.env`
- `VITE_API_BASE_URL`（default: http://localhost:3000）

---

## 10. Docker & Deployment（部署鎖定）

### 10.1 Docker
- 必須提供：
  - `docker-compose.yml`
  - `frontend` build
  - `backend` service

### 10.2 Ports
- Backend: 3000
- Frontend: 5173（Vite dev）/ 80（production 靜態服務，若有）

### 10.3 Hosting Targets（可選）
- Railway / Render / Fly.io
- 若要使用特定平台：需使用者指定

---

## 11. Scripts Contract（指令鎖定）

### 11.1 Backend `package.json` 必須包含
- `dev`
- `build`
- `start`
- `test`
- `test:coverage`

### 11.2 Frontend `package.json` 必須包含
- `dev`
- `build`
- `preview`

---

## 12. CI Gate（可選但建議）

若使用 CI（GitHub Actions）：
- 必須跑：
  - install
  - build
  - test
  - coverage gate

---

## 13. Change Control（變更控制）

任何以下變更都需要使用者批准：
- 新增套件
- 改 stack（框架/DB/測試工具）
- 改 major 版本
- 新增服務（例如 Redis、消息隊列）

---

## 14. AI Self-Check（AI 自檢清單）

交付前必須確認：
- [ ] 只使用 Allowlist 套件
- [ ] 未使用 Denylist 套件
- [ ] 版本符合鎖定政策
- [ ] build/test 可在本機與 Docker 內跑
- [ ] README 包含完整 build/run/test 步驟

---

## 15. Notes（可填寫區）

- 特定 UI library：`(none)`
- 特定部署平台：`(not specified)`
- 其他限制：`(none)`
