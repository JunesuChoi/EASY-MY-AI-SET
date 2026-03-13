# SKILL: Gemini Image Generation Automation 🎨✨

이 스킬은 AI 에이전트가 Playwright MCP를 사용하여 `gemini.google.com` 웹 인터페이스를 직접 조종하고, 고퀄리티 AI 이미지를 생성 및 수집하는 능력을 정의합니다.

## 📝 목적
- Gemini 구독 요금제의 강력한 이미지 생성 기능을 자동화하여 프로젝트 에셋 생성
- 자연어 프롬프트를 브라우저에 직접 입력하고 결과 이미지를 캡처 또는 다운로드
- 다량의 이미지 생성이 필요한 경우 반복 작업 자동화

## 🛠 사용 도구 (Playwright MCP Tools)
- `playwright_launch`: 브라우저를 실행합니다. (로그인 세션이 유지된 프로필 권장)
- `playwright_navigate`: `https://gemini.google.com`으로 이동합니다.
- `playwright_fill`: 이미지를 생성할 프롬프트(예: "Create an image of...")를 입력창에 넣습니다.
- `playwright_click`: '전송' 버튼을 클릭합니다.
- `playwright_screenshot`: 생성된 결과물을 확인하거나 이미지를 캡처합니다.

## 📋 조종 가이드라인
1. **입력창 찾기**: Gemini의 입력창은 대개 `contenteditable` 속성을 가진 `div`나 `textarea`입니다. `rich-textarea` 클래스나 `aria-label="Prompt"` 등을 활용하세요.
2. **생성 확인**: 이미지는 생성되는 데 시간이 걸립니다. "Generating..." 문구가 사라지거나 `img` 태그가 나타날 때까지 `waitForSelector`를 사용하세요.
3. **이미지 추출**: 생성된 이미지의 `src` 주소를 얻거나, 필요하다면 해당 영역을 스크린샷 찍어 저장하세요.
4. **인증 유지**: 이 스킬은 브라우저에 이미 Google 계정이 로그인되어 있다는 가정하에 작동합니다.

## 💬 예시 프롬프트
- "Gemini에 접속해서 '사이버펑크 스타일의 운동용 스마트 워치 디자인' 이미지를 생성해줘."
- "Gemini에서 로고 시안 3개를 뽑아보고 그 화면을 스크린샷 찍어서 보여줘."
- "이전 디자인 스킬로 만든 와이어프레임을 바탕으로 실사 스타일의 배경 이미지를 Gemini에서 만들어와."
