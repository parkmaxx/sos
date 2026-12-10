---
name: fix-with-repro
description: >-
  Fixes a bug in SOS by first writing a failing reproduction test, then
  the minimal fix, then running the repo's check commands and opening a PR
  with docs/agent/STATE.md updated in the same PR. Use when the user asks
  버그 수정, 고쳐줘, 회귀 수정, 재현 테스트, or an incident summary needs a fix.
---

# 재현 테스트 → 수정 → 검증 → PR (SOS)

```
- [ ] 0. main 최신화 + 브랜치 (다른 세션이 메인 체크아웃을 쓰고 있으면 git worktree)
- [ ] 1. docs/agent/STATE.md 「알려진 문제」·docs/agent/LESSONS.md 확인 → 증상·재현 조건 한 단락
- [ ] 2. 실패하는 테스트 작성 → 빨강 확인
- [ ] 3. 최소 수정 (별건은 PR 「별건」에만)
- [ ] 4. 재현 테스트 초록 + AGENTS.md §3 명령 전부 통과
- [ ] 5. STATE.md 갱신 · 원인이 실수였으면 LESSONS.md 1줄 → PR (자동 티어: 검증 통과 시 머지)
```

- `test/<주제>_test.dart`에 케이스 추가 → `flutter test test/<주제>_test.dart`로 빨강 확인. 목 데이터 저장소를 직접 테스트할 수 있으면 위젯보다 그쪽을 우선한다.

공통:

- **수정 전에 실패하지 않으면 재현이 아니다.** 재현이 안 되면 이유를 남기고 멈춘다(사람 판단).
- 금지: 재현 테스트 없이 수정만 올리기, 기존 테스트를 삭제하거나 skip해서 통과시키기, 픽스처에 비밀값·실명 넣기.
- PR 본문: 증상 · 원인(파일:줄) · 재현 테스트(수정 전 FAIL → 수정 후 PASS) · 검증 결과 · STATE 갱신.
