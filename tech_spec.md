
Technical Specification: Ringle AI Tutor
Project: Ringle AI Tutor Full Stack Implementation

Based on: Engineering_PRD.md, api_spec.md, database_schema.md

Goal: Define HOW to implement the requirements with strict separation of concerns.

1. 시스템 아키텍처 (System Architecture)
1.1 High-level 구조
Frontend: React (Vite) + TypeScript

UI Library: Tailwind CSS (Rapid UI development)

State Management: TanStack Query (Server State), Zustand (Global Client State)

Backend: Ruby on Rails (API Mode)

DB: PostgreSQL

Pattern: Service Object Pattern (Fat Model 방지, Business Logic 분리)

Infrastructure:

Audio Storage: Local Storage (Development) -> S3 (Production)

LLM/STT/TTS: External API Mocking Service (Interface Pattern 적용)

1.2 데이터 흐름 (Data Flow)
Init: Client 로드 시 useAuth로 토큰 확인 -> useMembership으로 권한 확인.

Voice Input: Web Audio API (MediaRecorder) -> Blob 변환 -> FormData 전송.

Processing: Rails Controller -> ConversationService -> STT_Service -> LLM_Service -> TTS_Service.

Response: Audio URL & Text 반환 -> Client AudioPlayer 재생 & UI 업데이트.

1.3 핵심 의존성 (Dependencies)
Client: axios, @tanstack/react-query, lucide-react (Icons), framer-motion (Waveform Ani).

Backend: pg, rack-cors, bcrypt (Auth), blueprinter (JSON Serializer).

2. 기능별 기술 명세 (Feature Detailed Specs)
[Feature 1: 멤버십 검증 및 차감 로직 (Backend)]
Target: app/services/membership_validator.rb

핵심 로직 (Core Logic):

validate_access!(user, action) 호출.

User의 active_memberships 조회 (Scope: expires_at > now AND status = active).

조회된 멤버십들의 permissions를 Join하여 요청된 action('talk' 등)이 포함되어 있는지 확인.

없으면 PermissionDeniedError 발생.

있으면, 해당 멤버십 중 **'횟수제(Count-based)'**가 있는지 확인.

만약 횟수제 멤버십을 사용해야 하는 상황이라면(우선순위 로직), decrement_count! 실행 (DB Transaction 필수).

데이터 모델 (Rails Model Methods):

# app/models/user.rb
def can_perform?(action)
   # Returns boolean based on cached permissions
end

예외 처리 (Error Handling):

ActiveRecord::RecordInvalid: 차감 시 0 미만이 될 경우 Rollback.

MembershipExpired: 체크 도중 만료된 경우.

[Feature 2: 대화 세션 상태 관리 (Frontend)]
Target: src/hooks/useConversation.ts

핵심 로직 (Core Logic):

대화방 진입 시 initiateConversation API 호출.

상태 머신(FSM) 운용: IDLE -> RECORDING -> PROCESSING -> PLAYING.

RECORDING: navigator.mediaDevices.getUserMedia 스트림 연결, VAD(Voice Activity Detection) 로직(Optional) 혹은 'Stop' 버튼 대기.

PROCESSING: 오디오 업로드 및 AI 응답 대기 (Optimistic Update 적용 불가 - AI 답변 예측 불가).

데이터 모델 (Types/Interfaces):

type ConversationStatus = 'idle' | 'recording' | 'processing' | 'playing';

interface Message {
  id: number;
  role: 'user' | 'assistant';
  content: string;
  audioUrl?: string;
  createdAt: string;
}

interface ConversationState {
  status: ConversationStatus;
  messages: Message[];
  currentAudio: HTMLAudioElement | null;
}

상태 관리 (State Management):

Local: useState로 ConversationStatus 관리.

Server: useMutation (sendMessage), useQuery (fetchMessages).

예외 처리:

MicrophonePermissionDenied: 브라우저 권한 거부 시 안내 UI 표시.

NetworkError: 오디오 전송 실패 시 '재전송' 버튼 활성화.

3. [프론트엔드] 클라이언트 데이터 설계 (Client Data Design)
Global State Tree (Zustand)
interface AuthStore {
  user: UserProfile | null;
  token: string | null;
  login: (token: string, user: UserProfile) => void;
  logout: () => void;
}

Server State Caching (React Query)
Keys:

['membership', 'types']: staleTime: Infinity (상품 정보는 잘 안 변함).

['my', 'membership']: staleTime: 0 (대화 끝날 때마다 갱신 필요 - 횟수 차감 때문).

['conversation', id]: staleTime: 5 mins.

Persistence
Key: ringle_auth_token

Method: localStorage. (보안상 httpOnly cookie가 좋으나, 이번 과제 범위에서는 구현 편의성을 위해 localStorage 허용).