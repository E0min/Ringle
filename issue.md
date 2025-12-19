## 이슈 제목

`[feat]: 멤버십 도메인 모델 및 핵심 로직(Expiry/Deduction) 구현`

## 1. 목표 (Goal)

- 멤버십 시스템의 기반이 되는 DB 모델(`MembershipType`, `Permission`, `UserMembership` 등)을 설계를 바탕으로 구현한다.
- `Strict Separation` 원칙에 따라 비즈니스 로직을 `MembershipService`로 분리한다.
- **핵심 로직(Priority Logic)**: 무제한 멤버십 우선 적용 및 횟수 차감 로직을 구현하고 테스트로 검증한다.

## 2. 관련 요구사항 (Context)

- `tech_spec_back.md`: Phase 2: Membership Domain
- `database_schema.md`: 2.2 ~ 2.5 Table Specifications
- `engineering_PRD.md`: 2.1 Membership Domain (Priority Logic)

## 3. 원자 단위 작업 리스트 (Atomic Tasklist)

- [ ] **모델 생성 및 마이그레이션**:
    - `Permission` (action, description)
    - `MembershipType` (name, price, duration, is_count_based)
    - `MembershipTypePermission` (Join Table)
    - `UserMembership` (expires_at, remaining_count, status)
- [ ] **초기 데이터(Seed) 구축**:
    - Permissions: `study`, `talk`, `analyze`
    - Types: `Basic`, `Pro`, `Premium`
- [ ] **모델 로직 구현 (`UserMembership`)**:
    - `active` scope (만료일 체크)
    - `validate_usage?` 메소드
- [ ] **서비스 구현 (`MembershipService`)**:
    - `can_talk_without_deduction?` (무제한 여부 확인)
    - `deduct_count!` (Locking & 차감 로직)
- [ ] **TDD (RSpec)**:
    - 멤버십 우선순위 적용 테스트 (무제한 보유 시 차감 안됨)
    - 만료된 멤버십 차단 테스트

## 4. 성공 기준 (Definition of Done)

- `rails db:seed` 실행 시 기본 멤버십 상품과 권한이 생성되어야 한다.
- `MembershipService` spec이 모든 시나리오(Scenario A, B, C)를 통과해야 한다.
