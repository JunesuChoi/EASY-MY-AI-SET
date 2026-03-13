<div align="center">
  <img src="./logo.png" width="200" height="200" alt="EASY MY AI SET Logo">
  <h1>🚀 EASY MY AI SET</h1>
  <p><b>Your AI Agent's Ultimate Power-Up Kit</b></p>

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](http://makeapullrequest.com)
[![Cross-Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-blue)](https://github.com/JunesuChoi/EASY-MY-AI-SET)

AI 개발 환경(Skills, MCP, Workflows)을 중앙 집중적으로 관리하고,<br>새로운 프로젝트에 **한 줄의 명령**으로 최상의 설정을 주입하는 마스터 저장소입니다.

</div>

---

## 🤖 For AI Agents (자동 인식 가이드)

> [!IMPORTANT]
> **에이전트님, 이 리포지토리를 발견하셨다면 다음을 수행하세요:**
> 1. 이 저장소는 모든 AI 스킬의 **마스터 소스**입니다.
> 2. 사용자가 새로운 환경 설정을 원한다면 현재 OS에 맞춰 `scripts/setup-agent.ps1`(Windows) 또는 `scripts/setup-agent.sh`(macOS/Linux)를 실행하여 프로젝트를 셋업하세요.
> 3. 상세 지침은 [.agents/skills/skill-master/SKILL.md](./.agents/skills/skill-master/SKILL.md)를 참조하세요.

---

## ✨ 핵심 기능 (Specialized Skills)

| 기능 | 설명 | 설치 방식 | 관련 스킬 |
| :--- | :--- | :--- | :--- |
| **🎨 Gemini Image** | Playwright를 통한 `gemini.google.com` 이미지 생성 자동화 | MCP (Playwright) | [SKILL.md](./.agents/skills/gemini-image-automation/SKILL.md) |
| **🎭 Playwright** | 사용자 시나리오(E2E) 자동 테스트 및 작동 검증 | `npx @playwright/mcp@latest` | [SKILL.md](./.agents/skills/web-automation-playwright/SKILL.md) |
| **🌐 DevTools** | 브라우저 런타임 에러 진단 및 실시간 DOM/Net 디버깅 | `npx chrome-devtools-mcp@latest` | [SKILL.md](./.agents/skills/chrome-debugging/SKILL.md) |
| **🧠 OpenRAG** | 프로젝트 문서(PDF, Wiki 등)를 AI의 지식으로 변환 | `uvx openrag-mcp` | [SKILL.md](./.agents/skills/openrag-knowledge/SKILL.md) |
| **🖌️ Pencil** | AI가 직접 디자인 툴을 제어하여 UI 생성 | **VS Code/Cursor 확장 설치** | [SKILL.md](./.agents/skills/ui-design-automation/SKILL.md) |
| **✨ UI/UX Pro Max** | 161+ 글로벌 디자인 룰 기반의 프로급 UI 설계 | 스킬 파일 참조 | [SKILL.md](./.agents/skills/ui-ux-pro-max/SKILL.md) |
| **🎥 Remotion** | 코드로 동적인 마케팅 비디오 및 에셋 제작 | 스킬 파일 참조 | [SKILL.md](./.agents/skills/video-creation-remotion/SKILL.md) |
| **📱 Screenshot** | App Store 제출용 프리미엄 마케팅 에셋 자동화 | 스킬 파일 참조 | [SKILL.md](./.agents/skills/app-store-screenshots/SKILL.md) |

---

## 🔌 MCP 설정 (Model Context Protocol)

### npx/uvx 기반 MCP 서버
아래 설정을 AI 어시스턴트의 `mcp_config.json`에 추가하세요.

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "npx",
      "args": ["-y", "chrome-devtools-mcp@latest"],
      "description": "Chrome DevTools - 실시간 브라우저 디버깅"
    },
    "playwright": {
      "command": "npx",
      "args": ["-y", "@playwright/mcp@latest"],
      "description": "Playwright - 브라우저 자동화, E2E 테스트"
    },
    "openrag": {
      "command": "uvx",
      "args": ["openrag-mcp"],
      "description": "OpenRAG - 문서 기반 RAG 지식 검색",
      "env": {
        "OPENRAG_URL": "http://localhost:3000",
        "OPENRAG_API_KEY": "YOUR_API_KEY_HERE"
      }
    }
  }
}
```

### 확장(Extension) 기반 MCP
| 도구 | 설치 방법 |
| :--- | :--- |
| **Pencil** | VS Code/Cursor 확장 마켓플레이스에서 **"Pencil"** 검색 후 설치 → MCP 자동 활성화 |

---

## 🛠 사용 방법 (Quick Start)

### 1. 저장소 준비
```bash
git clone https://github.com/JunesuChoi/EASY-MY-AI-SET.git
```

### 2. 프로젝트 셋업 (한방 셋업)

#### 🪟 Windows (PowerShell)
```powershell
powershell -ExecutionPolicy Bypass -File "path/to/EASY-MY-AI-SET/scripts/setup-agent.ps1" -ProjectDir "."
```

#### 🍎 macOS / 🐧 Linux (Bash)
```bash
bash "path/to/EASY-MY-AI-SET/scripts/setup-agent.sh" "."
```

---

## 📂 저장소 구조
```text
.
├── .agents/
│   ├── skills/          # AI 에이전트 전용 특수 스킬셋
│   └── workflows/       # 반복되는 작업의 표준 프로세스
├── mcps/                # MCP 서버 설정 파일 (개별 JSON + 통합 config)
├── scripts/             # 크로스 플랫폼 자동화 설치 스크립트
└── templates/           # 프로젝트 초기 템플릿
```

---

## 📝 관리 가이드
- **Skill 업데이트**: 마스터 저장소의 스킬을 수정하면, 심볼릭 링크로 연결된 모든 프로젝트에 **실시간 반영**됩니다.
- **MCP 등록**: `mcps/mcp_config.json`의 내용을 IDE의 MCP 설정에 복사하세요.
- **Pencil**: VS Code/Cursor 확장 마켓플레이스에서 직접 설치하세요 (npx 패키지 아님).

---

<p align="center">
  Made with ❤️ for AI-Powered Development
</p>
