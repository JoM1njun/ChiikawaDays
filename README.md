<p align="center">
  <b>한국어</b> · <a href="./README.en.md">English</a> · <a href="./README.ja.md">日本語</a> · <a href="./README.zh.md">中文</a>
</p>

<h1 align="center">ChiikawaDays</h1>

<p align="center">
  Godot 4 기반 3D 치이카와 마을 생활 시뮬레이션 팬게임
</p>

> [!NOTE]
> **개발 안내 및 버그 제보**
> 본 프로젝트는 AI를 활용해 진행 중인 **1인 개발 프로젝트**입니다. 플레이 중 자잘한 문제나 버그가 발생할 수 있으며, 발견하신 문제를 [Google Form](https://forms.gle/TujHnc7JSqK2vWFA8)로 제보해 주시면 참고하여 순차적으로 업데이트하겠습니다.

> [!WARNING]
> **현재 알려진 이슈 및 해결 내역**
> - **공통:** 플레이 중 간헐적으로 화면이 조금씩 끊기는 현상이 있을 수 있습니다.
> - **v1.1.0 해결:** 빈 텃밭 씨앗 심기 무반응, 포쉐트 갑옷 씨 대화 후 HUD 소실, 좌측 상단 HUD 겹침 및 로딩→시작 전환 멈춤 현상이 개선되었으며 앱·웹 아이콘이 일원화되었습니다. 자세한 내용은 [업데이트 소식 (UPDATE.md)](./UPDATE.md#ko)을 참고해 주세요.

> [!TIP]
> **플레이 권장 방식 안내**
> - **권장 환경:** 웹(itch.io)은 설치 없이 가볍게 체험 가능하지만 브라우저 한계로 그래픽·성능 차이가 있습니다. 쾌적한 플레이를 위해 **Android(`.apk`) 또는 Windows(`.exe`) 설치 플레이를 권장**합니다.
>
> **Android (갤럭시) APK 설치 안내**
> - **삼성 갤럭시:** **설정 > 보안 및 개인정보 보호 > 보안 위험 자동 차단**을 일시 해제 후 설치하고, **설치 완료 후 반드시 다시 켜주세요.**
> - **기타 안드로이드(Pixel 등):** APK 실행 시 안내에 따라 **이 출처 허용**을 켠 뒤 설치해 주세요.

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://jom1njun.itch.io/chiikawadays">
        <img src="docs/badges/play_web_ko.svg" alt="웹 바로 플레이 (itch.io)" width="270" />
      </a>
      <br />
      <a href="https://jom1njun.itch.io/chiikawadays"><b>🌐 웹 바로 플레이 (itch.io) →</b></a>
      <br />
      <sub>PC 브라우저 · iOS (설치 불필요)</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/download/v1.1.3/ChiikawaDays-v1.1.3-android-mobile.apk">
        <img src="docs/badges/download_android_ko.svg" alt="Android 다운로드 — Mobile / Vulkan" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/download/v1.1.3/ChiikawaDays-v1.1.3-android-mobile.apk"><b>📱 Android 다운로드 — Mobile / Vulkan →</b></a>
      <br />
      <sub>최신 기기 권장 (Vulkan · arm64-v8a)</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/download/v1.1.3/ChiikawaDays-v1.1.3-android-gl.apk">
        <img src="docs/badges/download_android_gl_ko.svg" alt="Android 다운로드 — Compatibility / GL" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/download/v1.1.3/ChiikawaDays-v1.1.3-android-gl.apk"><b>📱 Android 다운로드 — Compatibility / GL →</b></a>
      <br />
      <sub>구형 기기 · 에뮬레이터 · 스왑 오류 시 대안</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/download/v1.1.3/ChiikawaDays-v1.1.3-win64.exe">
        <img src="docs/badges/download_windows_ko.svg" alt="Windows 다운로드 (.exe)" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/download/v1.1.3/ChiikawaDays-v1.1.3-win64.exe"><b>💻 Windows 다운로드 (.exe) →</b></a>
      <br />
      <sub>단일 실행 파일 (ChiikawaDays-v1.1.3-win64.exe)</sub>
    </td>
  </tr>
</table>

<p align="center">
  <sub>📋 전체 릴리스 목록 및 SHA-256 체크섬 확인: <a href="https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.3">GitHub Releases (v1.1.3)</a> · <a href="https://github.com/JoM1njun/ChiikawaDays/releases/download/v1.1.3/ChiikawaDays-v1.1.3-web.zip">Web (.zip)</a> · <a href="https://github.com/JoM1njun/ChiikawaDays/releases/download/v1.1.3/SHA256SUMS.txt">SHA256SUMS.txt</a> · <a href="./UPDATE.md#ko">업데이트 소식 (UPDATE.md)</a></sub>
</p>

---

## 업데이트 소식

- **최신 버전 `v1.1.0`** (`2026-12-30 17:45 KST / 2026-12-30 08:45 UTC`): 새해 불꽃놀이 이벤트 및 일본 신년 이벤트(제야의 종·떡메치기·신년 장식 / 한·중 설날은 추후 업데이트 예정), 신규 의상(양털 옷·기모노 2종) 및 머리 장식 5종·코스튬 3D 메쉬 업그레이드, 일일 서브 퀘스트 32종·퀘스트 수첩 개편, 주요 버그 수정 및 앱·웹 아이콘 일원화 — **[전체 업데이트 내역 보기 (`UPDATE.md`)](./UPDATE.md#ko)**

---

## 렌더러별 빌드 구성

| 빌드 패키지 | 플랫폼 | Godot 프리셋 / 렌더러 | 특징 및 권장 대상 |
| :--- | :--- | :--- | :--- |
| `ChiikawaDays-v1.1.2-android-mobile.apk` | Android (arm64-v8a) | `Android` / **`mobile` (Vulkan)** | 최신 Android 기기 권장 (최상 그래픽·조명 품질) |
| `ChiikawaDays-v1.1.2-android-gl.apk` | Android (arm64-v8a) | `Android GL` / **`gl_compatibility` (OpenGL ES)** | 구형 기기·에뮬레이터·Vulkan 스왑 오류 발생 시 대안 |
| `ChiikawaDays-v1.1.2-windows-x64.zip` | Windows (x64) | `Windows Desktop` / **`mobile` (Vulkan)** | `ChiikawaDays.exe`(PCK 내장) 단일 실행 파일 ZIP 패키지 |
| `ChiikawaDays-v1.1.2-web.zip` ([itch.io](https://jom1njun.itch.io/chiikawadays)) | Web (HTML5) | `Web` / **`gl_compatibility` (WebGL 2)** | 설치 없이 브라우저 즉시 플레이 (통합 `icon.png` 및 캐시 갱신 적용) |

---

## 플랫폼별 권장 환경

| 플랫폼 | 지원 방식 | 권장 안내 |
| :--- | :--- | :--- |
| **iOS** | 웹 (itch.io) 전용 | 웹(itch.io)으로만 플레이할 수 있으며, 원활한 플레이를 위해 모바일 브라우저보다는 **노트북이나 PC 등 데스크톱 환경**을 추천합니다. |
| **Android** | 웹 (itch.io) / 앱 (APK) | 웹과 앱 모든 방식으로 플레이할 수 있지만, 쾌적한 성능과 조작을 위해 **GitHub Releases에서 APK를 설치해 플레이하는 것을 권장**합니다. |
| **PC (Windows / macOS / Linux)** | 웹 (itch.io) / Windows 앱 | 최신 데스크톱 브라우저에서 바로 플레이하거나 GitHub Releases에서 Windows 빌드를 다운로드해 즐길 수 있습니다. |

---

## 스크린샷 갤러리

> 각 이미지를 클릭하면 원본 크기로 확인할 수 있습니다.

<table>
  <tr>
    <td align="center" width="25%">
      <a href="docs/screenshots/chiikawa_home.png">
        <img src="docs/screenshots/chiikawa_home.png" alt="치이카와의 집" width="100%" />
      </a>
      <br />
      <sub>치이카와의 집</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/lobby.png">
        <img src="docs/screenshots/lobby.png" alt="중앙 마을 광장" width="100%" />
      </a>
      <br />
      <sub>중앙 마을 광장</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/village1.png">
        <img src="docs/screenshots/village1.png" alt="마을 연못 &amp; 상점가" width="100%" />
      </a>
      <br />
      <sub>마을 연못 &amp; 상점가</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/village2.png">
        <img src="docs/screenshots/village2.png" alt="마을 둘러보기 / 자유 시점" width="100%" />
      </a>
      <br />
      <sub>마을 둘러보기 / 자유 시점</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="25%">
      <a href="docs/screenshots/garden.png">
        <img src="docs/screenshots/garden.png" alt="텃밭 작물 재배" width="100%" />
      </a>
      <br />
      <sub>텃밭 작물 재배</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/with_friend.png">
        <img src="docs/screenshots/with_friend.png" alt="친구와 휴식 / 동굴 앞" width="100%" />
      </a>
      <br />
      <sub>친구와 휴식 / 동굴 앞</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/chat.png">
        <img src="docs/screenshots/chat.png" alt="하치와레의 집 대화" width="100%" />
      </a>
      <br />
      <sub>하치와레의 집 대화</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/myroom.png">
        <img src="docs/screenshots/myroom.png" alt="마이룸 3D 캐릭터 보기" width="100%" />
      </a>
      <br />
      <sub>마이룸 3D 캐릭터 보기</sub>
    </td>
  </tr>
</table>

---

## 조작법

### Web (PC 브라우저 / itch.io)

- **이동**: `WASD` 또는 방향키
- **시점 회전**: 마우스 드래그
- **줌**: 마우스 휠
- **모든 상호작용 및 UI**: 마우스 좌클릭 · 드래그

### Mobile (Android APK / 터치 기기)

- **이동 및 모든 상호작용**: 화면 **터치, 홀드, 드래그**
- **카메라 회전**: 화면 드래그
- **줌**: 핀치 (두 손가락 확대/축소)

---

## 프로젝트 소개 및 주요 기능

**ChiikawaDays**는 **Godot 4**로 제작된 3D 마을 생활 시뮬레이션 팬게임입니다. 파스텔 톤의 아기자기한 3D 마을을 자유롭게 돌아다니며 친구들과 어울리고, 작물을 키우고, 제초 자격증에 도전하며 자신만의 마을을 꾸며 나갈 수 있습니다.

- **챕터 · 퀘스트 수첩**: 에피소드별 스토리 진행 상황과 현재 퀘스트 목표를 한눈에 확인하고 보상을 받을 수 있습니다.
- **친구 목록**: 마을 주민들과 대화하고 선물을 나누며 함께 돌아다니고, 호감도와 해금 상태를 관리할 수 있습니다.
- **인벤토리 · 제초 자격증 · 마을 꾸미기**: 획득한 아이템과 장비를 관리하고, 5급부터 1급까지 제초 자격증 시험에 도전하며, 마을의 건물·길·울타리·조경을 원하는 대로 배치할 수 있습니다.
- **4단계 작물 성장 & 완숙 시점 기산 수확 여유 기간**: 씨앗을 심고 물을 주면 작물이 4단계에 걸쳐 성장하며, 최종 완숙 단계에 도달한 시점부터 수확 여유 기간이 계산되어 시들기 전에 여유롭게 수확할 수 있습니다.
- **상점가 다국어 표지판**: 북쪽 상점가의 각 상점 간판과 안내 표지판이 선택한 언어에 맞춰 자동으로 표시됩니다.
- **4개국어 실시간 전환**: 게임 플레이 중에도 **한국어 · 일본어 · 영어 · 중국어**를 즉시 전환할 수 있습니다.

---

> [!IMPORTANT]
> **저작권 및 팬메이드 고지**
> 본 프로젝트는 비영리 팬메이드 게임이며, 원작 및 캐릭터 등 모든 저작권은 『먼작귀(ちいかわ)』의 원작자 나가노(ナガノ) 작가 및 권리자에게 있습니다.
> 원작 권리자의 요청이 있을 경우 즉시 배포 중단 및 관련 조치를 취하겠습니다.
