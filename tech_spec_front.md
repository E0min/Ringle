# Technical Specification: Frontend (Ringle AI Tutor)
**Project:** Ringle AI Tutor Client Implementation
**Based on:** `Engineering_PRD.md`, `api_spec.md`
**Goal:** Implement a responsive, low-latency voice interface with strict state management.

---

## 1. System Architecture (Frontend)

### 1.1 High-level Structure
*   **Framework:** React (Vite) + TypeScript
*   **UI Library:** Tailwind CSS (Rapid UI development)
*   **State Management:**
    *   **Local State:** `useState`, `useReducer` (Complex Conversation State)
    *   **Server State:** React Query (Caching Membership/History)
    *   **Global Auth:** Context API or Zustand (`useAuth`)

### 1.2 Data Flow (Client-side)
1.  **Init:** App Load -> Check Auth Token -> Fetch Membership Status (`GET /my/membership_status`).
2.  **Voice Input:** Web Audio API (`webkitSpeechRecognition`) -> Text Event.
3.  **Request:** Send Text to API (`POST /messages`).
    *   *Validation (VAD):* Trim silence. If text length < 2 chars, show toast "Too short" and do not send.
    *   *Mobile Optimization:* Auto-stop recording after 60s (Abuse Prevention).
4.  **Response:** Receive JSON `{ user_message, ai_response }`.
5.  **Feedback:** Play Audio (`ai_response.audio_url`) -> Update Conversation UI (Text + Translation).

### 1.3 Key Dependencies
*   `axios`: API Client.
*   `lucide-react`: UI Icons.
*   `framer-motion`: Waveform Animation & UI Transitions.
*   `react-router-dom`: Navigation (Home, Chat, Login).

---

## 2. Feature Detailed Specs (Frontend)

### [Feature 1] Conversation Session Management
**Target:** `src/hooks/useConversation.ts`

#### Core Logic
*   **Initiation:** Enter Chat Page -> Call `POST /conversations` -> Receive `initial_message` -> Play Audio.
*   **STT Integration:**
    *   Use `window.SpeechRecognition` (or webkit prefix).
    *   Events: `onstart`, `onend`, `onresult` (text finalized), `onerror`.
*   **State Machine:**
    *   `IDLE`: Waiting for user input (Mic active).
    *   `LISTENING`: Detecting voice (Waveform active).
    *   `PROCESSING`: Sending text to server (Spinner).
    *   `SPEAKING`: AI is talking (User input blocked/queued).

#### Data Structures
```typescript
interface Message {
  id: number;
  role: 'user' | 'assistant';
  content: string;
  translation?: string; // Korean translation
  suggestion?: string;  // Recommended reply
  audioUrl?: string;    // TTS URL
  createdAt: string;
}

interface ConversationState {
  status: 'idle' | 'listening' | 'processing' | 'speaking';
  messages: Message[];
  currentAudio: HTMLAudioElement | null;
  isRecording: boolean; // UI Control
}

#### UI Interactions
*   **Mic Button:** Toggles system microphone. Shows **Waveform** when active.
*   **"Done" Button (Answer Completed):**
    *   User clicks "Done" -> Stops Recording -> Finalizes Text -> Sends to API.
    *   *Reason:* Precise control for user (prevents premature sending).
*   **Replay Button:**
    *   Each message bubble has a "Replay" icon.
    *   Click -> Re-fetches/Plays `audioUrl`.
```

### [Feature 2] Membership UI Logic
**Target:** `src/hooks/useMembership.ts`

*   **Logic:**
    *   Specific Permission Check: `hasPermission('talk')`.
    *   Expiration Warning: Show alert if `expires_at` is close.
    *   **Optimistic Update**: When entering chat, decrement local count immediately.
*   **Home Screen UI:**
    *   Display current Membership Tier & Remaing Count.
    *   **Purchase Button:** If no active membership, show "Buy Basic/Premium" buttons (Calls `POST /memberships`).

---

## 3. Error Handling (Client)
*   **Microphone Denied:** Show "Please allow microphone access" Guide.
*   **Network Error:** Retry logic for `POST /messages`.
*   **403 Forbidden:** "Membership Expired" Modal -> Redirect to Purchase.
