---
description: Playwright를 사용한 Gemini 이미지 생성 자동화 워크플로우
---

# Gemini Image Generation Workflow

이 워크플로우는 AI 에이전트가 `gemini.google.com`에 접속하여 사용자의 요청에 맞는 이미지를 생성하는 표준 절차입니다.

## 단계별 가이드

1. **브라우저 실행 및 접속**
   - `playwright_launch`를 실행하고 `https://gemini.google.com`으로 이동합니다.
   
2. **로그인 상태 확인**
   - 페이지 로드 후 로그인 화면이 뜨는지 확인합니다. 만약 로그인이 필요하다면 사용자에게 알립니다.

3. **프롬프트 입력**
   - 사용자가 요청한 이미지 생성 프롬프트 앞에 "Create an image of..." 또는 "Generate a picture of..."를 붙여 입력창에 넣습니다.
   - 예: "Create an image of a futuristic gym interior with neon lights."

4. // turbo
   **전송 및 대기**
   - 엔터 키를 누르거나 전송 버튼을 클릭합니다.
   - 이미지가 렌더링될 때까지(약 10~30초) 대기하며 상태를 모니터링합니다.

5. **결과 수집**
   - 이미지가 나타나면 스크린샷을 찍거나 이미지 URL을 추출합니다.
   - 사용자에게 결과물을 보여주고 추가 수정 사항이 있는지 묻습니다.
