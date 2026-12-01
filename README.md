# token-saver

Claude Code와 Codex에서 함께 쓰는 토큰 절약 스킬입니다.

- **읽기/실행/응답 규칙**: 필요한 범위만 읽고, 긴 출력은 자르고, 답변은 짧게 합니다.
- **체크포인트**: 작업 상태를 `.session/STATE.md`에 요약해 두고, `/compact`나 새 세션 뒤에는 이 파일만 읽고 이어갑니다.

## 설치

### Claude Code
```
/plugin marketplace add minmin02/saving-token
/plugin install token-saver@saving-token
```
플러그인에 포함된 hook이 compact/resume 직후 `.session/STATE.md`를 자동으로 컨텍스트에 넣습니다.

### Codex
```sh
git clone https://github.com/minmin02/saving-token.git
./saving-token/install-codex.sh
```
Codex에는 자동 주입 hook이 없으니 프로젝트 `AGENTS.md`에 한 줄 추가하면 좋습니다.
```
세션 시작 시 .session/STATE.md가 있으면 먼저 읽고 이어서 작업한다.
```

## 사용
- "토큰 아껴서 해줘", "체크포인트 저장해", "이어서 하자"라고 하면 스킬이 동작합니다.
- `.session/`은 개인 작업 상태이므로 `.gitignore`에 넣는 것을 권장합니다.

## 효과 확인
같은 작업을 스킬을 켠 상태와 끈 상태로 각각 돌리고, Claude에서는 `/context`, Codex에서는 `/status`로 비교합니다.
