## 이슈 제목

`[chore]: 백엔드 서버 초기화 및 기본 설정`

## 1. 목표 (Goal)

- Ruby on Rails (API Mode) 기반의 백엔드 프로젝트를 `backend` 디렉토리에 초기화하고, PostgreSQL 데이터베이스를 연동하여 개발 환경을 구축한다.

## 2. 관련 요구사항 (Context)

- `Engineering_PRD.md`:
  - **3.3 개발 품질 및 제약**: Backend: Ruby on Rails (Strict Constraint)
  - **1.1 핵심 목표**: Strict Separation (멤버십 관리와 대화 세션의 분리)
- `back_rules.md`:
  - **1. 아키텍처 및 설계 원칙**: Layered Architecture, Stateless

## 3. 원자 단위 작업 리스트 (Atomic Tasklist)

- [ ] Rails 프로젝트 생성 (`rails new backend --api --database=postgresql -T`)
  - `-T`: 기본 테스트 프레임워크 제외 (RSpec 추후 설정)
- [ ] 데이터베이스 설정 (`config/database.yml`) 및 생성 (`rails db:create`)
- [ ] `.gitignore` 및 기본 설정 파일 확인
- [ ] 서버 실행 확인 (`rails s`)

## 4. 성공 기준 (Definition of Done)

- `backend` 디렉토리 내에 Rails 프로젝트가 생성되어야 한다.
- `bin/rails s` 명령어로 서버가 정상적으로 실행되고 접속 가능해야 한다.
- 데이터베이스가 정상적으로 생성되어야 한다.
