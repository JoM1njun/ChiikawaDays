# ChiikawaDays Update Notes

[한국어](#ko) | [日本語](#ja) | [English](#en) | [中文](#zh)

> Latest Release: **v1.0.3** — `2026-12-26 20:37 KST (2026-12-26 11:37 UTC)`  
> Release Page: https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.0.3

---

<a id="ko"></a>
## 한국어

### v1.0.3 — `2026-12-26 20:37 KST (2026-12-26 11:37 UTC)`

#### 배포 빌드 (GitHub Release)
- **Web (HTML5):** `ChiikawaDays-v1.0.3-web.zip` · [itch.io 플레이](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64):** `ChiikawaDays-v1.0.3-windows-x64.zip` (압축 해제 후 `ChiikawaDays.exe` 실행)
- **Android APK (Mobile / Vulkan · 최신 기기 권장):** `ChiikawaDays-v1.0.3-android-mobile.apk` (arm64-v8a, 서명 완료)
- **Android APK (Compatibility / GL · 구형 기기·에뮬레이터 대안):** `ChiikawaDays-v1.0.3-android-gl.apk` (arm64-v8a, 서명 완료)
- **체크섬:** `SHA256SUMS.txt` · [v1.0.3 릴리스 페이지](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.0.3)

#### 주요 변경 사항
- **조명·렌더링 보정 (GL 실내 & Web 광장):** Mobile 렌더러 원형을 유지하면서 GL(Android GL · Windows/Web) 실내의 과노출·백화 현상과 조명 ON/OFF 토글 시 스탠드 밝기 과증폭을 해소했습니다. Web 야외·광장에는 기존 성능·발열 예산을 유지하는 경량 웜 톤 보정을 적용했습니다.
- **갑옷 씨 이벤트 NPC 3D 모델(`GLB`) 보정:** 포쉐트 갑옷 씨(`pochette_armor.glb`)와 노동 갑옷 씨(`labor_armor.glb`)의 투구 하부 턱을 상부 투구 깊이에 맞춰 전방 정렬(입 5×2 그릴 단차 유지)하고, 외피 선바이저 형태와 상부 중앙 세로 라인을 정돈했습니다.
- **UI/UX 반응형 개선 & 상호작용 다듬기:** 모바일·태블릿·데스크톱 웹 화면 비율별 반응형 스케일과 Safe Area 정렬을 적용하고, `ToastPanel` 초기 노출 및 장문 전체화면 확장을 차단했습니다. 카메라·지도·집 편집·그리드 버튼 축소(`0.5x`), 광장 크리스마스 트리 근접 터치 제한(`≤ 2.5m`), 옷장 3D 뷰 인벤토리 수동 토글 분리를 반영했습니다.
- **로케일·국가 판정 & 4개국어 완성도 강화:** OS 로케일 기반 최초 1회 자동 언어 설정(`ko`/`ja`/`en`/`zh`, 미지원 시 `en` 폴백), 언어와 분리된 국가 판정(`GLOBAL` 안전 폴백 및 설정 수동 변경·초기화), 8채 집 실내 가구·옷장·조명·실내 편집·3D 마이룸 4개국어 반영 및 Web CJK 폰트 두부(□) 깨짐 해소를 적용했습니다.

---

<a id="ja"></a>
## 日本語

### v1.0.3 — `2026-12-26 20:37 KST (2026-12-26 11:37 UTC)`

#### 配布ビルド (GitHub Release)
- **Web (HTML5):** `ChiikawaDays-v1.0.3-web.zip` ・ [itch.io でプレイ](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64):** `ChiikawaDays-v1.0.3-windows-x64.zip`（解凍後 `ChiikawaDays.exe` を実行）
- **Android APK (Mobile / Vulkan・最新端末推奨):** `ChiikawaDays-v1.0.3-android-mobile.apk`（arm64-v8a・署名済み）
- **Android APK (Compatibility / GL・旧端末・エミュレータ向け):** `ChiikawaDays-v1.0.3-android-gl.apk`（arm64-v8a・署名済み）
- **チェックサム:** `SHA256SUMS.txt` ・ [v1.0.3 リリースページ](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.0.3)

#### 主な変更点
- **照明・レンダリング調整（GL 室内＆Web 広場）:** Mobile レンダラーの表現を維持しつつ、GL（Android GL・Windows/Web）室内での露出オーバー・白飛びおよび室内灯 ON/OFF 時のスタンド輝度過増幅を解消しました。Web 版の屋外・広場にはパフォーマンス負荷を増やさない軽量のウォームトーン補正を適用しました。
- **鎧さんイベント NPC 3D モデル（`GLB`）調整:** ポシェットの鎧さん（`pochette_armor.glb`）と労働の鎧さん（`labor_armor.glb`）の兜の顎部分を上部と揃うよう前方整列（口元の 5×2 グリル段差は維持）し、外装サンバイザーの形状と上部中央の縦ラインを整えました。
- **UI/UX レスポンシブ改善＆インタラクション調整:** モバイル縦画面・タブレット・デスクトップ Web 向けの動的スケールと Safe Area 整列を導入し、`ToastPanel` の初期表示および長文時の全画面拡大を防止しました。カメラ・マップ・家編集・グリッドボタンの縮小（`0.5x`）、広場クリスマスツリーの近接タッチ制限（`≤ 2.5m`）、クローゼット 3D ビューでのインベントリ手動開閉分離を反映しました。
- **ロケール・国判定＆4言語対応の強化:** OS ロケールに基づく初回自動言語設定（`ko`/`ja`/`en`/`zh`、非対応時は `en` フォールバック）、言語設定から分離した国・地域判定（`GLOBAL` 安全フォールバックおよび設定での手動変更・リセット）、8軒の室内家具・クローゼット・照明・室内編集・3D マイルームの 4言語化、ならびに Web 版 CJK フォントの文字化け（□）解消を反映しました。

---

<a id="en"></a>
## English

### v1.0.3 — `2026-12-26 20:37 KST (2026-12-26 11:37 UTC)`

#### Release Builds (GitHub Release)
- **Web (HTML5):** `ChiikawaDays-v1.0.3-web.zip` · [Play on itch.io](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64):** `ChiikawaDays-v1.0.3-windows-x64.zip` (extract and run `ChiikawaDays.exe`)
- **Android APK (Mobile / Vulkan · Recommended for modern devices):** `ChiikawaDays-v1.0.3-android-mobile.apk` (arm64-v8a, signed)
- **Android APK (Compatibility / GL · Alternative for older devices/emulators):** `ChiikawaDays-v1.0.3-android-gl.apk` (arm64-v8a, signed)
- **Checksums:** `SHA256SUMS.txt` · [v1.0.3 Release Page](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.0.3)

#### What's New
- **Lighting & Rendering Calibration (GL Indoors & Web Plaza):** Preserved the Mobile renderer look while fixing overexposure/washed-out indoor lighting and lamp energy spikes on light ON/OFF toggles under GL (Android GL, Windows/Web). Added a lightweight single-pass warm calibration for Web outdoor/plaza lighting without increasing performance overhead.
- **Armor NPC 3D Model (`GLB`) Refinements:** Refined helmets on Pochette Armor (`pochette_armor.glb`) and Labor Armor (`labor_armor.glb`) with forward-aligned lower jaws (preserving the recessed 5×2 mouth grille), properly seated exterior visors, and cleaned-up upper center vertical lines while keeping original armor tones and pink bear crossbody bag colors.
- **Responsive UI/UX & Interaction Polish:** Added viewport-adaptive UI scaling and Safe Area layout across phones, tablets, and desktop Web; prevented initial `ToastPanel` flash and fullscreen overflow on long messages; resized camera, map, house-edit, and grid buttons (`0.5x` with minimum `48px` touch target); added proximity touch range (`≤ 2.5m`) for the plaza Christmas tree; and separated manual inventory toggling in the wardrobe 3D view.
- **Locale, Country Detection & 4-Language Coverage:** Added first-launch OS locale auto-detection (`ko`/`ja`/`en`/`zh` with `en` fallback), independent country/region detection (`GLOBAL` safe fallback plus manual override/reset in Settings), full 4-language localization across all 8 house interiors, wardrobe, lighting, indoor editing, and 3D My Room, and resolved Web CJK font tofu (`□`) fallback across `CanvasLayer` and `RichTextLabel`.

---

<a id="zh"></a>
## 中文

### v1.0.3 — `2026-12-26 20:37 KST (2026-12-26 11:37 UTC)`

#### 发布构建 (GitHub Release)
- **Web (HTML5):** `ChiikawaDays-v1.0.3-web.zip` · [在 itch.io 游玩](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64):** `ChiikawaDays-v1.0.3-windows-x64.zip`（解压后运行 `ChiikawaDays.exe`）
- **Android APK（Mobile / Vulkan · 推荐新款设备）:** `ChiikawaDays-v1.0.3-android-mobile.apk`（arm64-v8a，已签名）
- **Android APK（Compatibility / GL · 旧设备/模拟器备选）:** `ChiikawaDays-v1.0.3-android-gl.apk`（arm64-v8a，已签名）
- **校验文件:** `SHA256SUMS.txt` · [v1.0.3 发布页面](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.0.3)

#### 主要更新内容
- **光照与渲染校准（GL 室内与 Web 广场）:** 在完整保留 Mobile 渲染表现的同时，修复了 GL（Android GL、Windows/Web）室内过曝发白及开关室内灯时台灯亮度异常叠加的问题；为 Web 户外与广场应用了不增加额外性能开销的轻量暖色调校准。
- **盔甲先生事件 NPC 3D 模型（`GLB`）微调:** 精细调整了小包盔甲先生（`pochette_armor.glb`）与劳动盔甲先生（`labor_armor.glb`）头盔下颌前向对齐（保留嘴部 5×2 格栅凹陷层次）、外覆式护目镜结构及头盔顶部中央竖线，并保持原有灰阶质感与粉色小熊斜挎包色调。
- **响应式 UI/UX 与交互优化:** 针对手机竖屏、平板与桌面 Web 视口引入自适应缩放与 Safe Area 对齐，彻底拦截 `ToastPanel` 初始闪现及长文本全屏溢出；缩小相机、地图、屋内编辑与网格按钮（`0.5x`，保证最小 `48px` 触控区），为广场圣诞树增加近距离触控限制（`≤ 2.5m`），并分离衣柜 3D 视角下的背包手动开关。
- **语言/地区判定与 4 语种完善:** 新增首次启动按系统语言自动设置（支持 `ko`/`ja`/`en`/`zh`，其他语言默认回退 `en`）、独立于语言的国家/地区判定（缺失时安全回退 `GLOBAL`，支持设置内手动切换与恢复自动）、8 栋房屋室内家具/衣柜/照明/室内编辑/3D 我的房间全 4 语种本地化，以及修复 Web 端 CJK 字体方块（□）显示问题。
