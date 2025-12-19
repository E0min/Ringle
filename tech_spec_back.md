# Technical Specification: Backend (Ringle AI Tutor)
**Project:** Ringle AI Tutor Server Implementation
**Based on:** `Engineering_PRD.md`, `api_spec.md`, `database_schema.md`
**Goal:** Implement strict business logic, authorized API endpoints, and AI integration.

---

## 1. System Architecture (Backend)

### 1.1 High-level Structure
*   **Framework:** Ruby on Rails (API Mode)
*   **Database:** PostgreSQL
*   **AI Engine:** Google Gemini 2.5 Flash
*   **Design Pattern:** Service Object Pattern (Business Logic in `app/services`)

### 1.2 Data Flow (Server-side)
1.  **Request:** `POST /messages` (JSON: `{ content: "..." }`)
2.  **Auth Guard:** Validate Token & Membership Logic (`MembershipService`).
    *   *Graceful Completion:* If conversation < 1hr, allow even if expired.
3.  **Orchestration (`ConversationService`):**
    *   Call `LLMService` (Gemini) -> Get JSON `{ response, translation, suggestion }`.
    *   Call `TTSService` (External) -> Get Audio URL.
    *   Transaction: Save `Message` (User + AI).
4.  **Response:** Return JSON to Client.

### 1.3 Key Dependencies
*   `pg`: Database Adapter.
*   `rack-cors`: CORS for Frontend.
*   `blueprinter`: JSON Serialization.
*   `rack-attack`: Rate Limiting & Throttling.
*   `google-gemini`: Gemini API Client (or HTTP wrapper).

---

## 2. Feature Detailed Specs (Backend)

### [Feature 1] Membership Verification & Deduction
**Target:** `app/services/membership_service.rb`

#### Core Logic ("Priority Logic")
1.  **Check Unlimited First:** `active_memberships.where(is_count_based: false).exists?` -> **Pass**.
2.  **Check Count-based (Fallback):** `active_memberships.where(is_count_based: true).first` -> Decrement -> **Pass**.
3.  **Failure:** Raise `InsufficientPermission`.

### [Feature 2] Conversation & AI Integration
**Target:** `app/services/conversation_service.rb`, `app/services/llm_service.rb`

*   **LLM Prompting:**
    *   System Prompt: "You are an English Tutor. Format output as JSON."
    *   Fields: `response` (English), `translation` (Korean), `suggestion` (Next reply).

### [Feature 3] Standard Features (Basic CRUD)
**Note:** Standard RESTful Controllers.

*   **Membership Types:** `GET /membership_types`
*   **My Status:** `GET /my/membership_status` (Critical)
*   **Purchase:** `POST /memberships` (Mock)
*   **History:** `GET /conversations/:id`
*   **Admin:** `POST /admin/user_memberships` (Force Assign)

### [Feature 4] Abuse Prevention (Rate Limiting)
**Target:** `config/initializers/rack_attack.rb`

*   **Conversations:** 5 requests / minute / IP.
*   **Messages:** 2 requests / second / IP.

---

## 3. Implementation Sequence (Backend Focus)

### Phase 1: Foundation
1.  **Auth:** `User` model, `current_user`.
2.  **Infra:** CORS, ActiveStorage, Seeds (`MembershipTypes`).

### Phase 2: Membership Domain
1.  **Models:** `UserMembership`, `MembershipType`.
2.  **Service:** `MembershipService` (Priority Logic).
3.  **API:**
    *   `MembershipsController` (User functionality).
    *   `Admin::UserMembershipsController` (Assign/Revoke).
    *   `Admin::MembershipTypesController` (Create/Delete Types).

### Phase 3: Conversation Domain
1.  **Models:** `Conversation`, `Message`.
2.  **Services:** `LLMService` (Gemini), `TTSService`, `ConversationService`.
3.  **API:** `ConversationsController`.

---

## 4. Testing Strategy (RSpec)
*   `spec/services/membership_service_spec.rb`: Test Priority Logic (Unlimited vs Count).
*   `spec/services/conversation_service_spec.rb`: Test Graceful Completion (Expired User).
