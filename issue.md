## 이슈 제목

`[feat]: 멤버십 조회/구매 및 Admin 관리 API 구현`

## 1. 목표 (Goal)

- 클라이언트가 멤버십 정보를 조회하고 구매할 수 있는 API를 구현한다.
- 관리자가 유저의 멤버십을 강제 부여/회수하고, 멤버십 상품(Type)을 관리할 수 있는 Admin API를 구현한다.
- `Blueprinter`를 도입하여 JSON 응답을 일관성 있게 직렬화한다.

## 2. 관련 요구사항 (Context)

- `api_spec.md`: 2. Membership Domain & 4. Admin Domain
- `tech_spec_back.md`: Phase 2: Membership Domain -> API

## 3. 원자 단위 작업 리스트 (Atomic Tasklist)

- [ ] **Dependency**: `blueprinter` 젬 추가.
- [ ] **User API 구현**:
    - `GET /api/v1/membership_types`: 상품 목록 조회 (Serialize permissions).
    - `GET /api/v1/my/membership_status`: 내 멤버십 및 통합 권한(`active_memberships`, `permissions`, `can_talk`).
    - `POST /api/v1/memberships`: Mock 구매 로직 (성공 가정, UserMembership 생성).
- [ ] **Admin API 구현**:
    - `POST /api/v1/admin/user_memberships`: 멤버십 강제 부여.
    - `DELETE /api/v1/admin/user_memberships/:id`: 멤버십 회수(취소).
    - `POST /api/v1/admin/membership_types`: 상품 생성.
    - `DELETE /api/v1/admin/membership_types/:id`: 상품 삭제.
- [ ] **Routes**: `namespace :admin` 및 API 버전닝 라우트 설정.

## 4. 성공 기준 (Definition of Done)

- `curl` 또는 Postman 테스트 시 `api_spec.md`에 정의된 JSON 구조와 정확히 일치하는 응답이 내려와야 한다.
- `my/membership_status` 호출 시 `can_talk` 필드가 권한 보유 여부에 따라 정확히 `true/false`로 반환되어야 한다.
