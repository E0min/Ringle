# Backend Ruleset (back_ruleset.md)

이 룰셋은 AI가 서버 측 로직 및 인프라 코드를 작성할 때 준수해야 하는 엔지니어링 원칙입니다.

## 1. 아키텍처 및 설계 원칙

- **Layered Architecture**: Controller, Service, Repository(또는 DAO) 계층을 엄격히 분리한다.
- **비즈니스 로직 보호**: 도메인 로직은 Service 레이어에 집중시키고, Controller는 요청/응답 변환만 담당한다.
- **무상태성 (Stateless)**: 서버는 상태를 저장하지 않으며, 모든 인증 및 데이터 처리는 확장성을 고려하여 설계한다.

## 2. API 디자인 (RESTful)

- **명확한 리소스 경로**: URI는 명사형을 사용하고, HTTP Method(GET, POST, PUT, DELETE)를 목적에 맞게 사용한다.
- **일관된 응답 구조**: 성공/실패 시 공통된 JSON 포맷을 반환한다. (Status Code, Message, Data 등)
- **DTO(Data Transfer Object) 사용**: DB 엔티티를 클라이언트에 직접 노출하지 않고 반드시 DTO를 통해 전달한다.

## 3. 데이터베이스 및 쿼리

- **쿼리 최적화**: N+1 문제가 발생하지 않도록 Fetch Join이나 별도 쿼리를 사용한다.
- **트랜잭션 관리**: 데이터의 정합성을 위해 원자적 작업 단위(Atomic)를 Service 레이어에서 트랜잭션으로 묶는다.
- **인덱스 고려**: 검색 빈도가 높은 필드에 대해서는 인덱스 설계를 제안한다.

## 4. 보안 및 예외 처리

- **Validation**: 클라이언트의 모든 입력값은 서버에서 다시 한번 검증한다.
- **Global Error Handling**: 전역 예외 처리기(Global Exception Handler)를 통해 예측하지 못한 에러를 관리한다.
- **환경 변수**: API Key, DB 비밀번호 등 민감 정보는 절대로 코드에 하드코딩하지 않고 `.env` 파일로 관리한다.

## 5. AI 코딩 가이드

- **Test Driven**: 핵심 로직에 대해서는 Unit Test 코드를 함께 생성한다.
- **Logging**: 주요 로직 진입점 및 에러 발생 지점에 적절한 로그를 남기도록 작성한다.
- **Documentation**: Swagger/OpenAPI 등 문서화를 고려하여 주석이나 스펙을 작성한다.