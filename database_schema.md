제공해주신 **Ringle AI Tutor 프로젝트의 Database Schema & Model Specification** 내용을 가독성 있게 정리한 문서입니다. 내용은 수정하지 않고 구조와 서식만 최적화하였습니다.

---

# [Spec] Database Schema & Model Specification

**Project:** Ringle AI Tutor

**Reference:** `Engineering_PRD.md v1.0`

**Implementation:** Ruby on Rails (Active Record)

---

## 1. ER Diagram (Mermaid)

시스템의 핵심 엔티티 간 관계를 시각화합니다.

```mermaid
erDiagram
    Users ||--o{ UserMemberships : "purchases"
    Users ||--o{ Conversations : "participates in"
    
    MembershipTypes ||--o{ UserMemberships : "defines"
    MembershipTypes ||--o{ MembershipTypePermissions : "has"
    Permissions ||--o{ MembershipTypePermissions : "belongs to"

    Conversations ||--o{ Messages : "contains"
    
    %% Entity Definitions
    Users {
        bigint id PK
        string email "UK, Index"
        string password_digest
        string name
        string role "user | admin"
        datetime created_at
    }

    MembershipTypes {
        bigint id PK
        string name "Basic, Premium, etc."
        integer duration_days "For Period-based"
        integer initial_count "For Count-based"
        boolean is_count_based "Type differentiator"
        decimal price
    }

    Permissions {
        bigint id PK
        string action "study | talk | analyze"
        string description
    }

    MembershipTypePermissions {
        bigint id PK
        bigint membership_type_id FK
        bigint permission_id FK
    }

    UserMemberships {
        bigint id PK
        bigint user_id FK
        bigint membership_type_id FK
        datetime start_date
        datetime expires_at "Calculated (start + duration)"
        integer remaining_count "Nullable, for count-based"
        string status "active | expired | cancelled"
        datetime created_at
    }

    Conversations {
        bigint id PK
        bigint user_id FK
        string title
        datetime created_at
    }

    Messages {
        bigint id PK
        bigint conversation_id FK
        string role "user | assistant"
        text content
        string audio_url "Optional"
        datetime created_at
    }

```

---

## 2. Table Specifications (Schema Details)

### 2.1 Users (사용자)

가입한 회원 정보를 관리합니다.

| Column | Type | Constraints | Description |
| --- | --- | --- | --- |
| **id** | bigint | PK, Auto Increment |  |
| **email** | string | Not Null, Unique Index | 로그인 ID |
| **password_digest** | string | Not Null | BCrypt 암호화된 비밀번호 |
| **name** | string | Not Null | 사용자 표시 이름 |
| **role** | string | Default: 'user' | user, admin (Enum) |
| **created_at** | datetime | Not Null |  |
| **updated_at** | datetime | Not Null |  |

### 2.2 Membership Types (멤버십 상품 정의)

판매되는 멤버십 상품의 스펙을 정의합니다. (Meta Data)

| Column | Type | Constraints | Description |
| --- | --- | --- | --- |
| **id** | bigint | PK |  |
| **name** | string | Not Null | 상품명 (예: Basic 30일) |
| **duration_days** | integer | Default: 0 | 유효 기간 (일 단위) |
| **is_count_based** | boolean | Default: false | true면 횟수 차감형, false면 기간제 |
| **initial_count** | integer | Default: 0 | 횟수제일 경우 초기 제공 횟수 |
| **price** | decimal | Not Null | 가격 |

### 2.3 Permissions (권한 정의)

시스템에서 제어 가능한 기능 단위입니다. (Seed 데이터 권장)

| Column | Type | Constraints | Description |
| --- | --- | --- | --- |
| **id** | bigint | PK |  |
| **action** | string | Not Null, Unique | study, talk, analyze |
| **description** | string |  | 권한 설명 |

### 2.4 Membership Type Permissions (상품-권한 연결)

특정 멤버십 상품이 가지는 권한들을 정의하는 Join Table입니다.

| Column | Type | Constraints | Description |
| --- | --- | --- | --- |
| **membership_type_id** | bigint | FK, Index | membership_types.id 참조 |
| **permission_id** | bigint | FK, Index | permissions.id 참조 |

### 2.5 User Memberships (사용자 멤버십 보유 현황)

사용자가 실제로 구매하여 보유 중인 멤버십 인스턴스입니다.

* **Core Logic (Expiry):** `expires_at`은 생성 시점에 `duration_days`를 더해 계산하여 저장합니다.
* **Core Logic (Deduction):** 횟수제 차감 시, 유효한 기간제(무제한) 멤버십이 있다면 차감을 방어(Skip)해야 합니다.

| Column | Type | Constraints | Description |
| --- | --- | --- | --- |
| **id** | bigint | PK |  |
| **user_id** | bigint | FK, Index | users.id 참조 |
| **membership_type_id** | bigint | FK, Index | membership_types.id 참조 |
| **start_date** | datetime | Not Null | 시작 일시 |
| **expires_at** | datetime | Not Null, Index | 만료 일시 (조회 성능 최적화) |
| **remaining_count** | integer | Nullable | 잔여 횟수 (기간제는 NULL or 0) |
| **status** | string | Default: 'active' | active, expired, cancelled |

### 2.6 Conversations (대화 세션)

AI와의 대화 방 단위입니다.

| Column | Type | Constraints | Description |
| --- | --- | --- | --- |
| **id** | bigint | PK |  |
| **user_id** | bigint | FK, Index | users.id 참조 |
| **title** | string | Nullable | 대화 주제 요약 (Optional) |
| **created_at** | datetime | Not Null | 대화 시작 시간 |

### 2.7 Messages (대화 내용)

대화 내부의 개별 발화 내용입니다.

| Column | Type | Constraints | Description |
| --- | --- | --- | --- |
| **id** | bigint | PK |  |
| **conversation_id** | bigint | FK, Index | conversations.id 참조 |
| **role** | string | Not Null | user, assistant |
| **content** | text | Not Null | 메시지 본문 (영어) |
| **translation** | text | Nullable | [New] 한국어 번역 |
| **suggestion** | text | Nullable | [New] 추천 답변 (AI의 제안) |
| **audio_url** | string | Nullable | TTS 오디오 경로 (S3 등) |
| **created_at** | datetime | Not Null |  |

---

## 3. Performance & Integrity Strategy

### 3.1 인덱싱 전략 (Indexing Strategy)

* **user_memberships:** `index [:user_id, :expires_at, :status]` (Composite Index) - 유효 멤버십 조회 최적화.
* **membership_type_permissions:** `index [:membership_type_id, :permission_id]` - Join 쿼리 최적화.
* **messages:** `index [:conversation_id, :created_at]` - 대화 내역 시간순 정렬 조회 최적화.

### 3.2 정합성 정책 (Consistency)

* **Transaction:** 횟수 차감(`remaining_count` - 1) 시에는 반드시 `UserMembership.transaction` 블록 내에서 `lock!`을 사용하여 동시성 이슈(Race Condition)를 방지해야 함.

---

## 4. Rails Model Associations (Guideline)

"Strict Separation" 원칙에 따라 모델 관계를 정의합니다.

```ruby
# app/models/user.rb
class User < ApplicationRecord
  has_many :user_memberships
  has_many :membership_types, through: :user_memberships
  has_many :conversations

  # 유효한(만료되지 않고, 횟수가 남은) 멤버십 조회
  def active_memberships
    user_memberships.active.where('expires_at > ?', Time.current)
  end

  # 현재 유저가 가진 모든 권한 목록 (중복 제거)
  def current_permissions
    Permission.joins(membership_type_permissions: { membership_type: :user_memberships })
              .where(user_memberships: { user_id: id, status: 'active' })
              .where('user_memberships.expires_at > ?', Time.current)
              .distinct
              .pluck(:action)
  end
end

# app/models/membership_type.rb
class MembershipType < ApplicationRecord
  has_many :membership_type_permissions
  has_many :permissions, through: :membership_type_permissions
end

# app/models/user_membership.rb
class UserMembership < ApplicationRecord
  belongs_to :user
  belongs_to :membership_type

  enum status: { active: 'active', expired: 'expired', cancelled: 'cancelled' }

  # 검증 로직: 기간제와 횟수제 구분 처리
  def valid_usage?
    return false if expires_at < Time.current
    return false if membership_type.is_count_based? && remaining_count <= 0
    true
  end
end

```