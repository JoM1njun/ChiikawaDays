# ChiikawaDays Update Notes

[한국어](#ko) | [日本語](#ja) | [English](#en) | [中文](#zh)

> Latest Release: **v1.1.2** — `2026-12-31 20:55 KST (2026-12-31 11:55 UTC)`  
> Release Page: https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.2

---

<a id="ko"></a>
## 한국어

### v1.1.2 — `2026-12-31 20:55 KST (2026-12-31 11:55 UTC)` (핫픽스)

#### 변경 파일
- `events/new_year_fireworks/new_year_fireworks_event_3d.gd`
- `data/i18n/ui.json`
- `UPDATE.md`

#### 요약
- 12/31 카운트다운 박스 참여 게이트를 23:59부터 개방하도록 조정하고 `_countdown_armed_for_eve` 대기 플래그 및 상태 초기화를 반영했습니다.
- 23:59:00~23:59:49 클릭 시 카운트다운·카메라 잠금 없이 참여 대기 등록 및 4개국어 토스트(`new_year_fireworks.box_gate.before_window` / `armed`)만 안내하고, 23:59:50(`rem_sec` 1..10) 진입 시 카운트다운을 시작하도록 개선했습니다.

### v1.1.1 — `2026-12-30 18:45 KST (2026-12-30 09:45 UTC)`

#### 배포 빌드 (GitHub Release)
- **Web (HTML5 · `gl_compatibility`):** `ChiikawaDays-v1.1.1-web.zip` · [itch.io 플레이](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64 · `mobile`):** `ChiikawaDays-v1.1.1-windows-x64.zip` (압축 해제 후 `ChiikawaDays.exe` 실행)
- **Android APK (`mobile` / Vulkan · 최신 기기 권장):** `ChiikawaDays-v1.1.1-android-mobile.apk` (arm64-v8a, 서명 완료)
- **Android APK (`gl_compatibility` / GL · 구형 기기·에뮬레이터 대안):** `ChiikawaDays-v1.1.1-android-gl.apk` (arm64-v8a, 서명 완료)
- **체크섬:** `SHA256SUMS.txt` · [v1.1.1 릴리스 페이지](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.1)

#### 주요 버그 수정
- **신규 시작 시 이벤트 의상 기본 지급 버그 수정:** 세이브 생성·로드 과정에서 테스트용 자동 지급 코드가 남아 있어 신규 시작(`100 G`) 상태에서 이벤트 조건을 충족하지 않았는데도 양털 옷(`sheep_2027_costume`)과 기모노 2종이 인벤토리에 자동 지급되던 문제를 수정했습니다. 이제 신규 시작 시 가방이 `0/30`으로 시작되며, 이벤트 의상은 정식 조건(국가·이벤트 기간·포쉐트 갑옷 씨 대화)에서만 획득됩니다. 기존 세이브에 이미 보유 중인 의상은 그대로 보존됩니다.

### v1.1.0 — `2026-12-30 17:45 KST (2026-12-30 08:45 UTC)`

> [!NOTE]
> **설날 이벤트 안내:** 이번 업데이트에는 글로벌 새해 불꽃놀이와 일본 신년 이벤트가 우선 반영되었습니다. **한국과 중국의 설날 이벤트는 추후 업데이트를 통해 선보일 예정입니다.**

#### 배포 빌드 (GitHub Release)
- **Web (HTML5 · `gl_compatibility`):** `ChiikawaDays-v1.1.0-web.zip` · [itch.io 플레이](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64 · `mobile`):** `ChiikawaDays-v1.1.0-windows-x64.zip` (압축 해제 후 `ChiikawaDays.exe` 실행)
- **Android APK (`mobile` / Vulkan · 최신 기기 권장):** `ChiikawaDays-v1.1.0-android-mobile.apk` (arm64-v8a, 서명 완료)
- **Android APK (`gl_compatibility` / GL · 구형 기기·에뮬레이터 대안):** `ChiikawaDays-v1.1.0-android-gl.apk` (arm64-v8a, 서명 완료)
- **체크섬:** `SHA256SUMS.txt` · [v1.1.0 릴리스 페이지](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.0)

#### 주요 변경 사항
- **새해 불꽃놀이 이벤트 추가:** 12월 31일 23:30~1월 1일 00:10 광장 폭죽 상자에서 새해 카운트다운 및 10분간 이어지는 3D 불꽃놀이를 즐길 수 있습니다. 30초 직관 후에도 광산을 제외한 마을·상점가·텃밭을 자유롭게 거닐며 중심 산 상공의 불꽃놀이와 새해 응원 메시지를 감상할 수 있습니다.
- **일본 신년 이벤트 추가 (한·중 설날 추후 업데이트 예정):** 일본 지역 기준 마을 신사·토리이·초롱불·오마모리 부적 장식이 추가되었으며, 제야의 종 타종, 떡메치기(카가미모치 획득), 포쉐트 갑옷 씨 이벤트 보상 수령을 체험할 수 있습니다. 한국과 중국의 설날은 추후 업데이트 예정입니다.
- **신규 의상 추가 및 코스튬·머리 장식 5종 메쉬 업그레이드:** 새해 양털 옷과 일본 전통 기모노 2종(여성·남성)을 추가하고, 머리 장식 5종(꽃 화관·귀마개·루돌프 뿔·산타 모자·리본 베레모)과 코스튬의 3D 메쉬·디테일을 전면 업그레이드했습니다. 인벤토리 음식 양손 먹이기 모션도 추가했습니다.
- **일일 서브 퀘스트 & 퀘스트 수첩 개편:** 32종 일상 서브 퀘스트(매일 3종 갱신, 의뢰 NPC 스토리 대화·대면 보고 완료)와 퀘스트 수첩 필터·접기/펼치기, 메인·서브 2단 HUD 트래커, 제초(약초) 일일 시세 판매를 도입했습니다.
- **주요 버그 수정 및 앱/웹 개선:** 빈 텃밭 씨앗 심기 무반응 수정, 포쉐트 갑옷 씨 대화 후 HUD 소실·재터치 무응답 수정, 광장 통나무 벤치 양방향 착석 지원, 좌측 상단 HUD 겹침 및 실내 퇴장 순서 수정, 앱·웹 아이콘(`icon.png`) 일원화 및 로딩→시작 전환 멈춤 완화를 반영했습니다.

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

### v1.1.2 — `2026-12-31 20:55 KST (2026-12-31 11:55 UTC)`（ホットフィックス）

#### 変更ファイル
- `events/new_year_fireworks/new_year_fireworks_event_3d.gd`
- `data/i18n/ui.json`
- `UPDATE.md`

#### 概要
- 12/31 カウントダウン箱の参加ゲートを 23:59 から開放するよう調整し、`_countdown_armed_for_eve` 待機フラグと状態初期化を反映しました。
- 23:59:00〜23:59:49 のクリック時はカウントダウン・カメラ固定なしで参加待機登録および 4 言語トースト（`new_year_fireworks.box_gate.before_window` / `armed`）のみを表示し、23:59:50（`rem_sec` 1..10）到達時にカウントダウンを開始するよう改善しました。

### v1.1.1 — `2026-12-30 18:45 KST (2026-12-30 09:45 UTC)`

#### 配布ビルド (GitHub Release)
- **Web (HTML5・`gl_compatibility`):** `ChiikawaDays-v1.1.1-web.zip` ・ [itch.io でプレイ](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64・`mobile`):** `ChiikawaDays-v1.1.1-windows-x64.zip`（解凍後 `ChiikawaDays.exe` を実行）
- **Android APK (`mobile` / Vulkan・最新端末推奨):** `ChiikawaDays-v1.1.1-android-mobile.apk`（arm64-v8a・署名済み）
- **Android APK (`gl_compatibility` / GL・旧端末・エミュレータ向け):** `ChiikawaDays-v1.1.1-android-gl.apk`（arm64-v8a・署名済み）
- **チェックサム:** `SHA256SUMS.txt` ・ [v1.1.1 リリースページ](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.1)

#### 主な不具合修正
- **新規開始時にイベント衣装が自動付与される不具合を修正:** セーブ作成・ロード時のテスト用自動付与処理が残っていたため、新規開始（`100 G`）直後にイベント条件を満たしていない状態でも羊着ぐるみ（`sheep_2027_costume`）と着物2種がインベントリに付与されていた問題を修正しました。新規開始時はバッグ `0/30` で開始し、イベント衣装は正規条件（国・期間・ポシェットの鎧さんとの会話）でのみ獲得できます。既存セーブで所持済みの衣装はそのまま保持されます。

### v1.1.0 — `2026-12-30 17:45 KST (2026-12-30 08:45 UTC)`

> [!NOTE]
> **旧正月イベントのご案内:** 今回のアップデートでは新年花火イベントと日本のお正月イベントを先行実装しました。**韓国および中国の旧正月（ソルラル／春節）イベントは今後のアップデートで追加予定です。**

#### 配布ビルド (GitHub Release)
- **Web (HTML5・`gl_compatibility`):** `ChiikawaDays-v1.1.0-web.zip` ・ [itch.io でプレイ](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64・`mobile`):** `ChiikawaDays-v1.1.0-windows-x64.zip`（解凍後 `ChiikawaDays.exe` を実行）
- **Android APK (`mobile` / Vulkan・最新端末推奨):** `ChiikawaDays-v1.1.0-android-mobile.apk`（arm64-v8a・署名済み）
- **Android APK (`gl_compatibility` / GL・旧端末・エミュレータ向け):** `ChiikawaDays-v1.1.0-android-gl.apk`（arm64-v8a・署名済み）
- **チェックサム:** `SHA256SUMS.txt` ・ [v1.1.0 リリースページ](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.0)

#### 主な変更点
- **新年花火イベントを追加:** 12月31日 23:30〜1月1日 00:10、広場の花火箱からカウントダウンと10分間の3D打ち上げ花火を楽しめます。30秒の観覧後も鉱山を除く村・商店街・畑を自由に歩きながら中央の山の上空に上がる花火と新年メッセージを観賞できます。
- **日本のお正月イベントを追加（韓国・中国の旧正月は今後追加予定）:** 日本地域向けに神社・鳥居・提灯・お守り飾りを追加し、除夜の鐘突き、餅つき（鏡餅を獲得）、ポシェットの鎧さんからのイベント報酬受け取りを体験できます。韓国・中国の旧正月は今後のアップデート予定です。
- **新衣装の追加＆頭飾り5種・衣装 3D メッシュ強化:** 新年の羊着ぐるみと日本の着物2種（女性用・男性用）を追加し、頭飾り5種（花冠・イヤーマフ・トナカイの角・サンタ帽・リボンベレー帽）と衣装の 3D メッシュ表現を大幅にアップグレードしました。インベントリ食べ物の両手食べモーションも追加しています。
- **日替わりサブクエスト＆クエスト手帳刷新:** 32種の日常サブクエスト（毎日3種更新・依頼 NPC とのストーリー会話＆対面報告で完了）、クエスト手帳の絞り込み・折りたたみ表示、メイン／サブ2段 HUD トラッカー、雑草（薬草）の日替わり相場売却を導入しました。
- **主な不具合修正と品質改善:** 空の畑での種まき無反応を修正、ポシェットの鎧さん会話後の HUD 消失・再タップ無反応を修正、広場の丸太ベンチ両方向着席対応、左上 HUD 重なり・室内退出順の修正、アプリ・Web アイコン（`icon.png`）統一およびローディング→開始時の引っかかり軽減を反映しました。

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

### v1.1.2 — `2026-12-31 20:55 KST (2026-12-31 11:55 UTC)` (Hotfix)

#### Changed Files
- `events/new_year_fireworks/new_year_fireworks_event_3d.gd`
- `data/i18n/ui.json`
- `UPDATE.md`

#### Summary
- Adjusted the Dec 31 countdown box entry gate to open at 23:59 and added the `_countdown_armed_for_eve` waiting flag with proper state resets.
- Clicking between 23:59:00 and 23:59:49 now registers waiting without locking the camera or movement and shows a 4-language toast (`new_year_fireworks.box_gate.before_window` / `armed`), starting the countdown upon reaching 23:59:50 (`rem_sec` 1..10).

### v1.1.1 — `2026-12-30 18:45 KST (2026-12-30 09:45 UTC)`

#### Release Builds (GitHub Release)
- **Web (HTML5 · `gl_compatibility`):** `ChiikawaDays-v1.1.1-web.zip` · [Play on itch.io](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64 · `mobile`):** `ChiikawaDays-v1.1.1-windows-x64.zip` (extract and run `ChiikawaDays.exe`)
- **Android APK (`mobile` / Vulkan · Recommended for modern devices):** `ChiikawaDays-v1.1.1-android-mobile.apk` (arm64-v8a, signed)
- **Android APK (`gl_compatibility` / GL · Alternative for older devices/emulators):** `ChiikawaDays-v1.1.1-android-gl.apk` (arm64-v8a, signed)
- **Checksums:** `SHA256SUMS.txt` · [v1.1.1 Release Page](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.1)

#### Bug Fixes
- **Fixed Event Outfits Being Auto-Granted on New Save:** Removed leftover test auto-grant calls during save initialization/load that granted `sheep_2027_costume` and the 2 kimono outfits on a fresh start (`100 G`) without meeting event conditions. New saves now start cleanly with an empty bag (`0/30`), event outfits are only granted through their official gates (country/event window/Pochette Armor dialogue), and outfits already owned in existing saves are preserved.

### v1.1.0 — `2026-12-30 17:45 KST (2026-12-30 08:45 UTC)`

> [!NOTE]
> **Lunar New Year Notice:** This release introduces the global New Year Fireworks event and the Japan New Year event. **Korean and Chinese Lunar New Year (Seollal / Spring Festival) events are planned for a future update.**

#### Release Builds (GitHub Release)
- **Web (HTML5 · `gl_compatibility`):** `ChiikawaDays-v1.1.0-web.zip` · [Play on itch.io](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64 · `mobile`):** `ChiikawaDays-v1.1.0-windows-x64.zip` (extract and run `ChiikawaDays.exe`)
- **Android APK (`mobile` / Vulkan · Recommended for modern devices):** `ChiikawaDays-v1.1.0-android-mobile.apk` (arm64-v8a, signed)
- **Android APK (`gl_compatibility` / GL · Alternative for older devices/emulators):** `ChiikawaDays-v1.1.0-android-gl.apk` (arm64-v8a, signed)
- **Checksums:** `SHA256SUMS.txt` · [v1.1.0 Release Page](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.0)

#### What's New
- **New Year Fireworks Event:** From Dec 31 23:30 to Jan 1 00:10, start the countdown at the plaza fireworks box for a 10-minute 3D fireworks show over the central mountain—including a 30-second focused view followed by free exploration across outdoor zones (excluding the mine) and a two-panel New Year greeting message.
- **Japan New Year Event (Korea & China Lunar New Year Coming Later):** Added shrine, torii gates, lanterns, and omamori decorations for Japan, along with interactive Joya Bell ringing, mochi pounding (rewarding Kagami Mochi), and seasonal gift claiming from Pochette Armor. Korean and Chinese Lunar New Year events will arrive in a future update.
- **New Outfits & 5 Head-Accessory / Costume 3D Mesh Upgrades:** Added the New Year Sheep costume and 2 traditional Kimono outfits, upgraded the 3D meshes of 5 head accessories (Flower Crown, Earmuffs, Reindeer Antlers, Santa Hat, Ribbon Beret) and costumes, and added two-handed eating animations for inventory food items.
- **Daily Sub-Quests & Quest Notebook Revamp:** Added 32 daily sub-quests (3 refreshed daily with NPC intro dialogues and in-person turn-ins), Quest Notebook filters/accordions, a dual main/sub HUD tracker, and daily fluctuating market prices for selling gathered herbs.
- **Major Bug Fixes & Polish:** Fixed unresponsive seed planting on empty farm plots, fixed HUD disappearing and unresponsiveness after talking to Pochette Armor, enabled two-sided seating on the plaza log bench, fixed top-left HUD overlap and indoor fade order, unified app/web icons (`icon.png`), and smoothed the loading-to-start transition.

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

### v1.1.2 — `2026-12-31 20:55 KST (2026-12-31 11:55 UTC)`（热修复）

#### 变更文件
- `events/new_year_fireworks/new_year_fireworks_event_3d.gd`
- `data/i18n/ui.json`
- `UPDATE.md`

#### 摘要
- 将 12/31 倒计时烟花箱参与开放时间调整为 23:59，并新增 `_countdown_armed_for_eve` 等待标志及状态重置逻辑。
- 在 23:59:00~23:59:49 点击时不锁定视角与移动，仅登记等待并显示 4 语种提示吐司（`new_year_fireworks.box_gate.before_window` / `armed`），进入 23:59:50（`rem_sec` 1..10）时自动开始倒计时。

### v1.1.1 — `2026-12-30 18:45 KST (2026-12-30 09:45 UTC)`

#### 发布构建 (GitHub Release)
- **Web (HTML5 · `gl_compatibility`):** `ChiikawaDays-v1.1.1-web.zip` · [在 itch.io 游玩](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64 · `mobile`):** `ChiikawaDays-v1.1.1-windows-x64.zip`（解压后运行 `ChiikawaDays.exe`）
- **Android APK (`mobile` / Vulkan · 推荐新款设备):** `ChiikawaDays-v1.1.1-android-mobile.apk`（arm64-v8a，已签名）
- **Android APK (`gl_compatibility` / GL · 旧设备/模拟器备选):** `ChiikawaDays-v1.1.1-android-gl.apk`（arm64-v8a，已签名）
- **校验文件:** `SHA256SUMS.txt` · [v1.1.1 发布页面](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.1)

#### 主要 Bug 修复
- **修复新存档默认发放活动服装的问题：** 移除了存档初始化/加载时残留的测试自动发放代码，解决了全新开局（`100 G`）在未满足活动条件的情况下自动获得羊毛衣（`sheep_2027_costume`）与 2 款和服的问题。现在新存档背包干净地从 `0/30` 开始，活动服装仅可通过正式条件（地区·活动期间·小包盔甲先生对话）获取，旧存档中已拥有的服装保持不变。

### v1.1.0 — `2026-12-30 17:45 KST (2026-12-30 08:45 UTC)`

> [!NOTE]
> **春节活动预告：** 本次更新率先推出跨年烟花活动与日本新年活动。**韩国与中国春节（农历新年）活动将在后续更新中推出，敬请期待。**

#### 发布构建 (GitHub Release)
- **Web (HTML5 · `gl_compatibility`):** `ChiikawaDays-v1.1.0-web.zip` · [在 itch.io 游玩](https://jom1njun.itch.io/chiikawadays)
- **Windows (x64 · `mobile`):** `ChiikawaDays-v1.1.0-windows-x64.zip`（解压后运行 `ChiikawaDays.exe`）
- **Android APK (`mobile` / Vulkan · 推荐新款设备):** `ChiikawaDays-v1.1.0-android-mobile.apk`（arm64-v8a，已签名）
- **Android APK (`gl_compatibility` / GL · 旧设备/模拟器备选):** `ChiikawaDays-v1.1.0-android-gl.apk`（arm64-v8a，已签名）
- **校验文件:** `SHA256SUMS.txt` · [v1.1.0 发布页面](https://github.com/JoM1njun/ChiikawaDays/releases/tag/v1.1.0)

#### 主要更新内容
- **新增新年烟花活动：** 12 月 31 日 23:30 至 1 月 1 日 00:10 期间，可在广场烟花箱触发新年倒计时与持续 10 分钟的 3D 烟花表演（30 秒专注观赏后可在除矿山外的户外区域自由漫步观赏中央山顶烟花，并附带 2 格新年祝福对话）。
- **新增日本新年活动（韩/中春节将于后续更新推出）：** 为日本地区新增神社、鸟居、灯笼与御守装饰，并可体验敲除夜之钟、捣年糕（获得镜饼）以及向小包盔甲先生领取节日奖励。韩国与中国春节活动将在后续更新中推出。
- **新增服装与 5 款头饰/服装 3D 模型升级：** 新增新年羊毛衣与 2 款日式传统和服（女款·男款），全面升级 5 款头饰（花环、耳罩、驯鹿角、圣诞帽、蝴蝶结贝雷帽）与多款服装的 3D 模型细节，并新增背包食物双手进食动作。
- **每日支线任务与任务手账改版：** 新增 32 项日常支线任务（每日刷新 3 项，支持委托 NPC 剧情对话与当面汇报完成），改版任务手账筛选/折叠结构与主/支线双层 HUD 追踪，并新增除草药草的每日浮动收购价。
- **主要 Bug 修复与体验优化：** 修复空菜地播种无响应问题、修复与小包盔甲先生对话后 HUD 消失及再次点击无响应问题、支持广场木凳双向入座、修复左上角 HUD 重叠与进屋退场顺序、统一应用与网页端图标（`icon.png`）并优化加载至开场的过渡卡顿。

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
