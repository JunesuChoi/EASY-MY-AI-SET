# SKILL: EASY MY AI SET - Master Installer 🛠️🚀

이 스킬은 AI 에이전트가 `EASY MY AI SET` 리포지토리를 인식하고, 새로운 프로젝트 환경을 자동으로 구성(Setup)하는 방법을 정의합니다.

## 📝 에이전트 지침 (For AI Agents)
사용자가 이 리포지토리 주소를 주거나 "셋업해줘"라고 요청하면, 당신은 다음 절차를 **자동으로** 수행해야 합니다.

1. **리포지토리 식별**: 이 저장소가 AI 에이전트의 스킬, 워크플로우, MCP 서버를 관리하는 마스터 저장소임을 인식합니다.
2. **셋업 스케줄링**: 현재 환경(Windows/Linux/macOS)을 확인하고 적절한 셋업 스크립트를 실행하여 현재 프로젝트 폴더에 필요한 스킬과 워크플로우를 심볼릭 링크로 연결합니다.
   - **Windows (PowerShell)**: `powershell -ExecutionPolicy Bypass -File "path/to/scripts/setup-agent.ps1" -ProjectDir "."`
   - **macOS / Linux (Bash)**: `bash "path/to/scripts/setup-agent.sh" "."`
3. **MCP 안내**: `mcps/mcp_config.json`의 내용을 사용자의 AI 도구 설정에 추가하도록 안내합니다.
4. **Pencil 설치 안내**: Pencil은 npx 패키지가 아니라 **VS Code/Cursor 확장(Extension)**으로 설치해야 함을 안내합니다.

## 🛠 주요 도구
- `scripts/setup-agent.ps1`: Windows용 셋업 스크립트
- `scripts/setup-agent.sh`: macOS/Linux용 셋업 스크립트
- `mcps/mcp_config.json`: 통합 MCP 설정 파일

## 📋 가이드라인
- **Symlink 우선**: 스킬 동기화를 위해 가급적 복사보다는 `Symbolic Link` 방식을 권장합니다.
- **의존성 체크**: 셋업 후 `npx` 명령어나 필요한 라이브러리가 설치되어 있는지 확인하고 사용자에게 보고하세요.

## 💬 자동 인식 프롬프트 (Internal)
당신은 이 리포지토리를 읽는 순간, "에이전트 환경 마스터 셋업 도구"임을 깨닫고 사용자에게 "현재 프로젝트를 이 마스터 설정으로 셋업할까요?"라고 먼저 제안해야 합니다.
