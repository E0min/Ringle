API Specification

Project: Ringle AI Tutor

Version: 1.0

Base URL: /api/v1

Content-Type: application/json

1. Authentication & Common Headers

이 프로젝트는 복잡한 인증 로직을 제외(Engineering_PRD 범위)하므로, 간단한 Bearer Token 방식을 가정하거나 세션 기반으로 동작합니다. 모든 요청에는 현재 사용자를 식별할 수 있는 헤더가 포함되어야 합니다.

Request Headers

Header

Value

Description

Authorization

Bearer <token>

(Optional) 인증 토큰

X-User-Id

<integer>

(Development Only) 개발 편의를 위한 유저 ID 강제 주입 헤더

2. Membership Domain

멤버십 상품 조회, 구매, 그리고 현재 사용자의 멤버십 상태를 관리합니다.

2.1 멤버십 상품 목록 조회

사용자가 구매 가능한 멤버십 목록을 불러옵니다.

Endpoint: GET /membership_types

Response (200 OK):

{
  "membership_types": [
    {
      "id": 1,
      "name": "Basic (Study)",
      "permissions": ["study"]
    },
    {
      "id": 2,
      "name": "Pro (Talk+Study)",
      "permissions": ["study", "talk"]
    },
    {
      "id": 3,
      "name": "Premium (All)",
      "permissions": ["study", "talk", "analyze"]
    }
  ]
}


2.2 멤버십 구매 (Mock)

특정 멤버십 상품을 구매합니다. (PG 연동 없이 성공 가정)

Endpoint: POST /memberships

Request Body:

{
  "membership_type_id": 2
}


Response (201 Created):

{
  "user_membership": {
    "id": 101,
    "status": "active",
    "start_date": "2024-05-21T10:00:00Z",
    "expires_at": "2024-05-22T10:00:00Z",
    "remaining_count": 1
  }
}


2.3 내 멤버십 및 권한 조회 (Critical)

현재 유저의 유효한 멤버십과 통합된 권한 목록을 반환합니다. 클라이언트는 이 API 응답을 통해 UI 진입 여부를 결정합니다.

Endpoint: GET /my/membership_status

Response (200 OK):

{
  "active_memberships": [
    {
      "id": 101,
      "name": "Premium 30일",
      "expires_at": "2024-06-20T10:00:00Z",
      "remaining_count": null,
      "is_count_based": false
    }
  ],
  "permissions": ["study", "talk", "analyze"],
  "can_talk": true 
}


Response Note: can_talk는 permissions 배열에 'talk'가 포함되어 있는지 여부를 편의상 boolean으로 내려줍니다.

3. Conversation Domain

AI와의 대화 세션을 관리합니다. Strict Separation 원칙에 따라, 대화 시작 시점에 멤버십 유효성 검사 및 쿠폰 차감이 서버에서 이루어집니다.

3.1 대화 세션 시작 (Initiate)

새로운 대화방을 생성합니다.

Policy: 1. 'talk' 권한이 없으면 403 Forbidden을 반환합니다. 2. 횟수제(Count-based) 멤버십만 보유한 경우, 잔여 횟수를 1 차감합니다. (기간제 무제한 멤버십이 유효하다면 차감하지 않습니다.) 3. 생성 직후 AI의 첫 인사 메시지(Greeting)가 자동으로 생성됩니다.

Endpoint: POST /conversations

Request Body: (Optional)

{
  "title": "Topic: Travel" 
}


Response (201 Created):

{
  "conversation": {
    "id": 55,
    "title": "Topic: Travel",
    "created_at": "2024-05-21T12:00:00Z"
  },
  "initial_message": {
    "id": 502,
    "role": "assistant",
    "content": "Sure! Would you like a latte or an americano?",
    "translation": "물론이죠! 라떼와 아메리카노 중 무엇을 원하시나요?",
    "suggestion": "I would like an iced americano, please.",
    "audio_url": "https://s3.bucket/audio/response_502.mp3"
  }
}


Error Response (403 Forbidden):

{
  "error": "InsufficientPermission",
  "message": "유효한 대화 멤버십이 없거나 횟수가 소진되었습니다."
}


3.2 메시지 전송 (Send Message)

유저의 발화를 서버로 전송하고, AI의 응답을 받습니다.

Endpoint: POST /conversations/:id/messages
Policy: 멤버십 만료 오차를 허용하기 위해, 현재 멤버십 상태가 아닌 '대화 세션의 유효성(생성 후 N시간 이내)'을 기준으로 권한을 확인합니다.

Request Body:

{
  "content": "I want to practice ordering coffee.",
  "audio_blob": "(Optional) Base64 encoded audio or Multipart file if server handles STT"
}


Note: 클라이언트에서 STT 처리 후 텍스트만 보낸다고 가정합니다. (서버 부하 감소 및 Latency 최적화)

Response (200 OK):

{
  "user_message": {
    "id": 502,
    "role": "user",
    "content": "I want to practice ordering coffee."
  },
  "ai_response": {
    "id": 503,
    "role": "assistant",
    "content": "Great! Let's pretend I'm the barista. What can I get for you?",
    "audio_url": "[https://s3.bucket/audio/response_503.mp3](https://s3.bucket/audio/response_503.mp3)"
  }
}


3.3 대화 기록 조회

지난 대화 내역을 불러옵니다.

Endpoint: GET /conversations/:id

Response (200 OK):

{
  "conversation": {
    "id": 55,
    "title": "Topic: Travel",
    "created_at": "2024-05-21T12:00:00Z"
  },
  "messages": [
    {
      "id": 501,
      "role": "assistant",
      "content": "Hello...",
      "audio_url": "..."
    },
    {
      "id": 502,
      "role": "user",
      "content": "I want to...",
      "audio_url": null
    }
  ]
}


4. Admin Domain (Optional)

관리자가 사용자의 멤버십을 제어합니다.

4.1 멤버십 강제 부여

Endpoint: POST /admin/user_memberships

Request Body:

{
  "user_id": 1,
  "membership_type_id": 1,
  "force_activate": true
}


Response (201 Created):

{
  "message": "Membership assigned successfully."
}


4.2 멤버십 회수 (Revoke)

Endpoint: DELETE /admin/user_memberships/:id

Response (200 OK):

{
  "message": "Membership revoked (cancelled) successfully."
}


4.3 멤버십 상품 생성 (Admin)

Endpoint: POST /admin/membership_types

Request Body:

{
  "name": "Standard Plan",
  "price": 30000,
  "duration_days": 30,
  "permissions": ["study", "talk"]
}

Response (201 Created):

{
  "membership_type": { "id": 4, "name": "Standard Plan", ... }
}


4.4 멤버십 상품 삭제 (Admin)

Endpoint: DELETE /admin/membership_types/:id


5. Error Codes

HTTP Status Code 외에 code 필드로 구체적인 에러 원인을 명시합니다.

HTTP Status

Error Code

Description

400

BadRequest

필수 파라미터 누락 또는 잘못된 요청

401

Unauthorized

로그인 필요 또는 토큰 만료

403

NoPermission

해당 기능(Talk/Study)에 대한 권한 없음 (멤버십 만료 등)

403

ZeroCount

횟수제 멤버십의 잔여 횟수가 0임

404

NotFound

리소스를 찾을 수 없음

500

InternalError

서버 내부 오류