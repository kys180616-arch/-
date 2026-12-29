# 중부재해예방(주) 브리핑 (Android APK 빌드 패키지)

이 패키지는 **중부재해예방(주) 브리핑(산업안전 최신정보 포털)** 웹 앱을 안드로이드 APK로 빌드하기 위한 완성형 프로젝트입니다.

---

## 방법 1. GitHub Actions로 PC 설치 없이 APK 자동 빌드 (가장 쉬움)

1. [GitHub](https://github.com)에서 새 저장소(Repository)를 만듭니다 (Public / Private 모두 가능).
2. 압축을 푼 폴더 안의 모든 파일(`.github` 숨김 폴더 포함)을 해당 저장소에 업로드(Push)합니다.
3. 저장소 상단 **Actions** 탭에서 `Build Android APK` 워크플로우가 완료되면(약 2~3분 소요), 하단 **Artifacts > Jungbu-Safety-Briefing-APK**를 클릭해 `app-debug.apk`를 다운로드합니다.
4. 안드로이드 스마트폰으로 APK 파일을 옮겨 설치합니다.

---

## 방법 2. Android Studio에서 직접 빌드

1. Android Studio를 실행하고 **Open**을 눌러 압축을 푼 폴더를 선택합니다.
2. Gradle 동기화가 완료되면 상단 메뉴에서 **Build > Build Bundle(s) / APK(s) > Build APK(s)**를 클릭합니다.
3. 생성된 `app/build/outputs/apk/debug/app-debug.apk` 파일을 스마트폰에 설치합니다.

---

## 포함된 안드로이드 네이티브 기능
- `localStorage` 영구 저장 지원 (TBM 체크리스트 · 내 스크랩 유지)
- 네이티브 클립보드 연동 (`AndroidBridge.copyText`로 요약 복사·TBM 리포트 복사 완벽 동작)
- 안드로이드 뒤로가기 버튼 지원
- 전용 앱 아이콘 (중부재해예방(주) 로고 엠블럼 적용)
