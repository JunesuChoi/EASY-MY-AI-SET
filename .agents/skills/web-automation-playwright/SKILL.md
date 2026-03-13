# SKILL: E2E Testing & Browser Automation with Playwright 🎭

이 스킬은 AI 에이전트가 Microsoft Playwright를 사용하여 웹 애플리케이션의 테스트를 자동화하고, 브라우저 상의 복잡한 사용자 시나리오를 실행하는 능력을 정의합니다.

## 📝 목적
- **엔드투엔드(E2E) 테스트**: 사용자 로직(로그인, 결제, 데이터 입력 등)이 실제로 작동하는지 자동으로 검증합니다.
- **시각적 회귀 테스트**: 새로운 코드가 기존 UI 레이아웃을 깨뜨리지 않았는지 스크린샷 비교를 통해 확인합니다.
- **환경 간 호환성 검사**: Chromium, Firefox, WebKit 등 다양한 엔진에서 앱이 정상 작동하는지 자동 확인합니다.
- **데이터 크롤링 및 수집**: 동적 웹 페이지에서 정보를 수동 개입 없이 수집합니다.

## 🛠 사용 도구 (MCP Tools)
- `playwright_launch`: 새로운 브라우저 인스턴스를 시작합니다.
- `playwright_navigate`: 특정 URL로 이동하여 페이지를 로드합니다.
- `playwright_screenshot`: 현재 페이지 상태를 고해상도 이미지로 저장합니다.
- `playwright_click`: 버튼이나 링크를 실제 사용자처럼 클릭합니다.
- `playwright_fill`: 입력 폼에 텍스트를 입력합니다.
- `playwright_evaluate`: 페이지 내에서 JavaScript를 실행하여 DOM 상태를 확인합니다.

## 📋 가이드라인
1. **탄력적 선택자(Resilient Selectors)**: ID나 CSS 클래스보다는 `getByRole`, `getByText`, `getByPlaceholder` 등 사용자가 인식하는 레이블 기반 선택자를 우선 사용하세요.
2. **상태 대기**: 요소를 조작하기 전 `waitForSelector`나 `waitForLoadState`를 사용하여 비동기 렌더링이 완료되었는지 항상 확인하세요.
3. **결과 검증**: 조작 후에는 반드시 스크린샷을 찍거나 `evaluate`를 통해 기대한 결과(예: 성공 메시지 노출 등)가 나타났는지 확인하세요.

## 💬 예시 프롬프트
- "Playwright를 사용해서 내 앱의 로그인 시나리오가 작동하는지 테스트 코드를 짜고 직접 실행해줘."
- "새로 추가된 다크 모드 버튼을 클릭했을 때 모든 UI 요소의 대비율이 정상인지 스크린샷을 찍어 확인해줘."
- "현재 페이지에서 모든 테이블 데이터를 긁어와서 CSV로 정리해줘."
