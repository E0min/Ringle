# Tasklist: Ringle AI Tutor Implementation

This checklist follows the strict dependency order defined in `tech_spec.md` and `implementation_plan.md`.
**Workflow:** Create Issue -> Develop -> Verify -> Commit -> Check off item.

## Phase 1: Foundation (기반 공사)
> *Goal: Establish database connection, authentication basics, and infrastructure.*

- [x] **[Backend] User & Auth Foundation**
    - `User` model with mock authentication (`current_user` by Header).
    - `db/seeds.rb` for User creation.
- [x] **[Backend] Infrastructure Setup**
    - `ActiveStorage` installation (for Audio).
    - `rack-cors` configuration (Allow localhost:5173).

## Phase 2: Membership Domain (정책 및 방어)
> *Goal: Implement Membership Tiers, Permissions, and Priority Deduction Logic.*

- [ ] **[Backend] Membership Models & Logic**
    - `MembershipType` (Seed: Basic, Pro, Premium).
    - `UserMembership` (Scope: `active`, Expiry Check).
    - `MembershipService` (Priority Logic + Locking).
- [ ] **[Backend] Membership API**
    - `GET /membership_types`
    - `GET /my/membership_status`
    - `POST /memberships` (Mock Purchase).
- [ ] **[Backend] Admin API**
    - `POST /admin/user_memberships` (Assign).
    - `DELETE /admin/user_memberships/:id` (Revoke).
    - `POST /admin/membership_types` (Create Type).
    - `DELETE /admin/membership_types/:id` (Delete Type).

## Phase 3: Conversation Domain (핵심 기능)
> *Goal: Implement AI Chat, STT/TTS pipeline, and Graceful Completion.*

- [ ] **[Backend] Conversation Core Models**
    - `Conversation` model.
    - `Message` model (content, role, translation, suggestion, audio_url).
- [ ] **[Backend] Services (LLM & orchestration)**
    - `LLMService` (Gemini 2.5 Flash + JSON Parsing).
    - `TTSService` (Mock/External).
    - `ConversationService` (Membership Check + Orchestration).
- [ ] **[Backend] Conversation API**
    - `POST /conversations` (Init logic).
    - `POST /messages` (Chat loop).
    - `GET /conversations/:id` (History).

## Phase 4: Frontend Development (Client)
> *Goal: Connect React Frontend to Backend APIs.*

- [ ] **[Frontend] Foundation & Auth**
    - Global State Setup (Zustand/Context).
    - API Client (Axios) setup with Headers.
- [ ] **[Frontend] Membership UI**
    - Membership Status Display (Home Screen).
    - Purchase Interaction (Home Screen -> Mock API).
- [ ] **[Frontend] Conversation UI**
    - Web Speech API Integration (STT).
    - Chat Interface (Bubble, Waveform).
    - **Interactions:** Mic Toggle, "Done" Button, Replay Button.
    - **Logic:** VAD/Silence Check, Auto-stop Timer.

## Phase 5: Verification & Polish
- [ ] **[QA] End-to-End Testing (Manual)**
- [ ] **[Refactor] Code Cleanup & Comments**
