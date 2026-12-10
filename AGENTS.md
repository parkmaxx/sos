# SOS — 근처 도움 요청 앱 골격 — 에이전트 입구

Cursor·Hermes·Codex 등 **모든 에이전트의 입구**다. 규칙 본문은 여기에 복사하지 않는다. 내용이 다르면 아래에 링크한 원문이 정본이다.
공통 표준: 프로젝트 store `workflows/app-agent-standard.md` (도입 2026-12-11 KST)

## 1. 읽는 순서

1. 이 파일
2. [docs/agent/STATE.md](./docs/agent/STATE.md) — 현재 상태·진행 중·다음 할 일·알려진 문제. **이미 아는 것을 다시 조사하지 않는다.**
3. [docs/agent/LESSONS.md](./docs/agent/LESSONS.md) — 이 레포에서 이미 밟은 실수. 「다음부터」 규칙을 어기지 않는다.
4. 관련 규칙·문서: `.cursor/rules` 없음 · [README.md](./README.md)(이번 범위·비범위 고정) · 기획 [docs/README.md](./docs/README.md) (01~11)
5. 결정: [docs/decisions/](./docs/decisions/README.md) — 되돌리기 어려운 결정. 어기는 변경이면 먼저 묻는다.
6. 절차(스킬): `.cursor/skills/<이름>/SKILL.md`를 열어 체크리스트대로 한다.

## 2. 구성

| 폴더 | 역할 |
| --- | --- |
| `lib`·`test` | Flutter 앱(로컬/목 데이터만) |
| `docs` | 기획 문서 01~11 (토큰·마이닝 등은 이번 범위 밖) |

## 3. 명령

| 목적 | 위치 | 명령 | CI |
| --- | --- | --- | --- |
| 의존성 | 루트 | `flutter pub get` | — |
| 분석 | 루트 | `flutter analyze` | — |
| 테스트 | 루트 | `flutter test` | — |

CI: **없음** — 위 명령을 PR 전에 직접 실행하고 결과를 PR 본문에 붙인다. 운영 백엔드가 없어 `incident-triage` 스킬은 두지 않는다.

## 4. 금지

- **티어: 자동.** PR → §3 명령 통과 → 빌더가 머지한다.
- main 직접 푸시 금지. 항상 브랜치 → PR.
- **비범위 고정**: 토큰·USDC·마이닝·지갑·온체인·실 GPS·푸시·시크릿/API 키를 구현하지 않는다(README). 범위를 바꾸려면 먼저 묻는다.

## 5. 버그 수정은 재현 테스트부터

고치기 전에 **실패하는 테스트**를 만들고, 수정 후 같은 테스트가 통과하는 것을 PR에 남긴다. → [`fix-with-repro`](./.cursor/skills/fix-with-repro/SKILL.md)

## 6. 작업이 끝나면 (의무)

- [docs/agent/STATE.md](./docs/agent/STATE.md)를 **같은 PR에서** 갱신한다(최근 변경 1줄 + 진행/다음/문제 정리, 50줄 이내).
- **새 교훈이 있으면 [docs/agent/LESSONS.md](./docs/agent/LESSONS.md) 갱신**(CI 실패 수정·리뷰/사람 지적·revert·장애 원인 확인·DoD fail). 같은 원인이면 기존 항목을 고치고, 반복되면 규칙으로 승격한다.
- 되돌리기 어려운 결정을 했으면 `docs/decisions/NNNN-<주제>.md`를 추가한다.
- PR 본문: 무엇 · 왜 · 검증(실행 결과) · STATE/LESSONS 갱신 여부.

## 7. 스킬

| 상황 | 스킬 |
| --- | --- |
| 버그 수정 → PR | [`fix-with-repro`](./.cursor/skills/fix-with-repro/SKILL.md) |
