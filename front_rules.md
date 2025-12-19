# Frontend Ruleset (front_ruleset.md)

이 룰셋은 AI가 코드를 작성할 때 반드시 준수해야 하는 엔지니어링 원칙입니다.

## 1. 기본 원칙

- **선언적 코드**: '어떻게(How)'보다 '무엇을(What)' 하는지 명확히 드러낼 것.
- **관심사 분리**: UI(컴포넌트), 로직(Hook), 데이터(Store/API)를 엄격히 분리한다.
- **함수형 프로그래밍**: 불변성을 유지하고, 순수 함수 위주로 작성한다.

## 2. 컴포넌트 설계

- **Atomic Design 기반**: 재사용 가능한 원자 단위 컴포넌트부터 구성한다.
- **Props Interface**: 모든 컴포넌트는 TypeScript interface로 Props를 명확히 정의한다.
- **Presentational & Container**: 비즈니스 로직은 컴포넌트 외부나 Custom Hook으로 추출한다.

## 3. 기술 스택 및 컨벤션

- **언어**: TypeScript (Strict Mode)
- **상태 관리**: 전역 상태는 필요한 경우에만 최소화하여 사용한다.
- **스타일링**: 일관된 테마 시스템을 사용하며, 매직 넘버(Magic Number) 사용을 금지한다.

## 4. AI 코딩 가이드

- **Step-by-Step**: 한 번에 하나의 기능만 구현하고 승인을 받는다.
- **No Unused Code**: 사용하지 않는 라이브러리나 주석 처리된 코드를 생성하지 않는다.
- **Error Handling**: 모든 비동기 작업에는 에러 핸들링 로직(Try-Catch, Error Boundary)을 포함한다.

## 5. 승인 프로세스

- AI는 코드를 제안할 때 '왜 이 방식이 최적인지' 짧게 설명한다.
- 승인 전까지는 코드베이스 전체를 수정하는 명령을 금지한다.