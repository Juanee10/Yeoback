# 여백 (YEOBACK)

Windows용 집중 기록 데스크톱 앱입니다. 오늘의 할 일을 정하고 집중 시간과 소감을 기록하며 D-Day 계획을 관리합니다.

## 설치 및 실행

1. GitHub 저장소의 Releases에서 Yeoback-Windows.zip을 다운로드합니다.
2. ZIP 전체를 원하는 폴더에 압축 해제합니다.
3. Yeoback.exe를 실행합니다. 바탕 화면에서 사용하려면 실행 파일의 바로가기를 만드세요.

## 사용법

1. 오늘 할 것에서 할 일을 입력하거나 D-Day 계획의 오늘 분량을 불러옵니다.
2. 집중 시작을 누릅니다. 종료할 때 배운 내용 등을 3줄 이상 작성하고 소감을 남깁니다.
3. D-Day에서 목표와 기간을 입력해 일일 계획을 만들고 필요하면 날짜별로 수정합니다.
4. 소감 모음과 실패 모음에서 기록을 확인합니다.
5. 환경 설정에서 기본 오프라인 엔진을 사용하거나 원하는 AI 제공자를 연결할 수 있습니다.

기록은 Windows의 앱 데이터 폴더에 저장됩니다.

## 개발 및 빌드

Node.js 22를 설치한 뒤 프로젝트 폴더에서 실행합니다.

```powershell
npm install
npm run build
npm start
```

Windows 배포 파일은 빌드 후 `./package-windows.ps1`로 생성합니다. 결과는 release 폴더에 저장됩니다. GitHub Actions의 Windows portable build를 수동 실행하면 빌드 결과를 다운로드할 수 있습니다. v로 시작하는 태그를 푸시하면 Release도 생성합니다.
