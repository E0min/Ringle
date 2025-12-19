## 이슈 제목

`[chore]: 프론트엔드 프로젝트 초기화 및 기본 설정`

## 1. 목표 (Goal)

- `frontend` 디렉토리에 React + TypeScript 기반의 클라이언트 프로젝트를 초기화하고, 기본 개발 환경을 구축한다.
- Vite를 빌드 도구로 사용하여 빠르고 효율적인 개발 환경을 구성한다.

## 2. 관련 요구사항 (Context)

- `Engineering_PRD.md`:
  - **3.3 개발 품질 및 제약**: Client: React + TypeScript
  - **1.1 핵심 목표**: Strict Separation (멤버십 관리와 대화 세션의 분리)
- `front_rules.md`:
  - **3. 기술 스택 및 컨벤션**: TypeScript (Strict Mode)

## 3. 원자 단위 작업 리스트 (Atomic Tasklist)

- [ ] React + TypeScript 프로젝트 생성 (`npm create vite@latest frontend -- --template react-ts`)
- [ ] 의존성 설치 (`npm install`)
- [ ] `tsconfig.json` 확인 (Strict Mode 설정)
- [ ] 불필요한 초기 파일 정리 (App.css 등)
- [ ] 개발 서버 실행 확인 (`npm run dev`)

## 4. 성공 기준 (Definition of Done)

- `frontend` 디렉토리 내에 React/TypeScript 프로젝트가 생성되어야 한다.
- `npm run dev` 명령어로 개발 서버가 정상적으로 실행되고 브라우저 접속이 가능해야 한다.
- 콘솔에 에러 없이 "Clean"한 상태여야 한다.
