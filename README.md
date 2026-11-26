# work-dispatch

Claude Code용 작업 분배 스킬입니다. 총괄(Opus)이 요청을 조각으로 나누고, 조각마다 난이도를 판정해 알맞은 모델의 작업자(Haiku·Sonnet·Opus·Fable)에게 맡긴 뒤 결과를 검토·통합합니다. 목표는 같은 품질을 더 적은 사용량과 시간으로 끝내는 것입니다.

## 구성
- `SKILL.md` — 총괄 절차(스킬 본문)
- `env-notes.md` — 작업자 공용 환경 요령(Windows, 한글·엑셀 COM 등)
- `agents/*-worker.md` — 작업자 정의 4개(haiku·sonnet·opus·fable)
- `install.ps1` — 이 PC의 `~/.claude`에 설치

## 설치 (Windows)
```
git clone https://github.com/ymcrux/work-dispatch.git
cd work-dispatch
powershell -ExecutionPolicy Bypass -File install.ps1
```
1. 설치 후 Claude Code에서 **새 세션**을 시작합니다(작업자 정의는 세션 시작 때 읽힘).
2. 확인: 새 세션에서 `/work-dispatch`가 보이고, 에이전트 목록에 `haiku-worker` 등 4개가 있으면 완료.

이미 설치된 파일은 `~/.claude/backup-work-dispatch-<시각>`에 백업한 뒤 덮어씁니다. 작업자 정의만 설치하려면 `install.ps1 -AgentsOnly`.

업데이트는 `git pull` 후 `install.ps1`을 다시 실행합니다.
