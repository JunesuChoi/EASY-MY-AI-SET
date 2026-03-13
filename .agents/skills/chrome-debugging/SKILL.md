# SKILL: Advanced Browser Debugging & Automation with Chrome DevTools 🌐

이 스킬은 AI 에이전트가 Chrome DevTools MCP를 사용하여 브라우저 내부 상태(DOM, Console, Network, Performance)에 직접 접근하고, 웹 애플리케이션의 디버깅 및 자동화를 수행하는 능력을 정의합니다.

## 📝 목적
- 실행 중인 웹 앱의 런타임 오류(Console log) 실시간 진단 및 수정
- 복잡한 DOM 구조 분석 및 CSS 스타일 실시간 조정
- 네트워크 요청(API call) 모니터링을 통한 백엔드 연동 디버깅
- 브라우저 기반 자동화 테스트 수행

## 🛠 사용 도구 (MCP Tools)
- `chrome.runtime.evaluate`: 브라우저 컨텍스트 내에서 직접 JavaScript 코드를 실행합니다.
- `chrome.dom.get_document`: 현재 페이지의 전체 DOM 트리를 가져옵니다.
- `chrome.page.navigate`: 특정 URL로 브라우저를 이동시킵니다.
- `chrome.network.get_requests`: 발생한 네트워크 요청 내역 및 응답 값을 확인합니다.
- `chrome.console.get_messages`: 브라우저 콘솔에 찍힌 로그 및 에러 메시지를 수집합니다.

## 📋 가이드라인
1. **런타임 확인 우선**: 코드를 수정하기 전, 실제 브라우저에서 어떤 에러가 발생하고 있는지 `console.get_messages`로 먼저 확인하세요.
2. **선택자 검증**: 요소 클릭이나 값 입력을 자동화할 때, `dom.get_document`를 통해 CSS 선택자가 유효한지 먼저 검증하세요.
3. **네트워크 디버깅**: API 요청이 실패할 경우, `network.get_requests`를 통해 요청 헤더와 응답 바디를 상세히 분석하세요.

## 💬 예시 프롬프트
- "내 앱의 브라우저 콘솔에 찍힌 에러 메시지를 읽고 원인을 분석해줘."
- "현재 브라우저에 떠 있는 로그인 버튼의 CSS 선택자를 찾아서 클릭 이벤트를 발생시켜줘."
- "네트워크 탭을 감시하면서 `/api/login` 요청이 들어오면 응답 값을 알려줘."
