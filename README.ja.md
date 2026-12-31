<p align="center">
  <a href="./README.md">한국어</a> · <a href="./README.en.md">English</a> · <b>日本語</b> · <a href="./README.zh.md">中文</a>
</p>

<h1 align="center">ChiikawaDays</h1>

<p align="center">
  Godot 4 ベースの 3D ちいかわ村スローライフシミュレーション・ファンゲーム
</p>

> [!NOTE]
> **開発案内・バグ報告**
> 本プロジェクトはAIを活用して進めている**個人開発プロジェクト**です。プレイ中に細かな不具合やバグが発生する場合があります。お気づきの点がありましたら、[Google Form](https://forms.gle/io4uB1RZyafmHtWu9)までご報告いただければ、今後のアップデートにて順次反映いたします。

> [!WARNING]
> **現在確認されている問題および修正状況**
> - **共通:** プレイ中に時折、動作が少し引っかかる（カクつく）現象が発生する場合があります。
> - **v1.1.0 修正済み:** 空の畑で種まきが反応しない問題、ポシェットの鎧さんとの会話後に HUD が消える問題、左上 HUD の重なり、ローディングから開始時の引っかかりを改善し、アプリ・Web アイコンを統一しました。詳細は[アップデート情報（UPDATE.md）](./UPDATE.md#ja)をご確認ください。

> [!TIP]
> **推奨プレイ環境のご案内**
> - **推奨環境:** Web 版（itch.io）はインストール不要で手軽に体験できますが、ブラウザ環境の制限により画質や動作に差があります。快適なプレイのため、**Android（`.apk`）または Windows（`.exe`）版のインストールを推奨**します。
>
> **Android APK インストール案内**
> - **Samsung Galaxy:** **設定 > セキュリティおよびプライバシー > 自動ブロッカー**を一時的にオフにしてインストールし、**完了後は必ず再度オンに戻してください。**
> - **その他 Android（Pixel など）:** APK 実行時の案内に従い**この提供元のアプリを許可**をオンにしてインストールしてください。

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://html-classic.itch.zone/html/21719657-2999943/index.html?v=1798719287">
        <img src="docs/badges/play_web_ja.svg" alt="Webでプレイ (itch.io)" width="270" />
      </a>
      <br />
      <a href="https://jom1njun.itch.io/chiikawadays"><b>🌐 Web（itch.io）で今すぐプレイ →</b></a>
      <br />
      <sub>PCブラウザ・iOS（インストール不要）</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-mobile.apk">
        <img src="docs/badges/download_android_ja.svg" alt="Android ダウンロード — Mobile / Vulkan" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-mobile.apk"><b>📱 Android ダウンロード — Mobile / Vulkan →</b></a>
      <br />
      <sub>最新端末推奨（Vulkan・arm64-v8a）</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-gl.apk">
        <img src="docs/badges/download_android_gl_ja.svg" alt="Android ダウンロード — Compatibility / GL" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-gl.apk"><b>📱 Android ダウンロード — Compatibility / GL →</b></a>
      <br />
      <sub>旧端末・エミュレータ・スワップエラー時の代替版</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-windows-x64.zip">
        <img src="docs/badges/download_windows_ja.svg" alt="Windows ダウンロード (.zip)" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-windows-x64.zip"><b>💻 Windows ダウンロード（.zip） →</b></a>
      <br />
      <sub>解凍して ChiikawaDays.exe を実行</sub>
    </td>
  </tr>
</table>

<p align="center">
  <sub>📋 リリースノート・SHA-256 チェックサム一覧: <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest">GitHub Releases (v1.1.2)</a> · <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/SHA256SUMS.txt">SHA256SUMS.txt</a> · <a href="./UPDATE.md#ja">アップデート情報 (UPDATE.md)</a></sub>
</p>

---

## アップデート情報

- **最新バージョン `v1.1.0`**（`2026-12-30 17:45 KST / 2026-12-30 08:45 UTC`）: 新年花火イベント＆日本お正月イベント（除夜の鐘・餅つき・正月飾り／韓国・中国の旧正月は今後アップデート予定）、新衣装（羊着ぐるみ・着物2種）＆頭飾り5種・衣装 3D メッシュ強化、日替わりサブクエスト32種＆手帳刷新、主要バグ修正とアイコン統一 — **[詳細な更新履歴を見る（`UPDATE.md`）](./UPDATE.md#ja)**

---

## レンダラー別ビルド構成

| パッケージ | プラットフォーム | Godot プリセット / レンダラー | 特徴・推奨対象 |
| :--- | :--- | :--- | :--- |
| `ChiikawaDays-v1.1.2-android-mobile.apk` | Android (arm64-v8a) | `Android` / **`mobile` (Vulkan)** | 最新 Android 端末推奨（最高品質の照明・グラフィック） |
| `ChiikawaDays-v1.1.2-android-gl.apk` | Android (arm64-v8a) | `Android GL` / **`gl_compatibility` (OpenGL ES)** | 旧端末・エミュレータ・Vulkan スワップエラー時の代替版 |
| `ChiikawaDays-v1.1.2-windows-x64.zip` | Windows (x64) | `Windows Desktop` / **`mobile` (Vulkan)** | PCK 内蔵 `ChiikawaDays.exe` 単体実行 ZIP パッケージ |
| `ChiikawaDays-v1.1.2-web.zip` ([itch.io](https://jom1njun.itch.io/chiikawadays)) | Web (HTML5) | `Web` / **`gl_compatibility` (WebGL 2)** | インストール不要のブラウザ版（統一 `icon.png`・キャッシュ更新対応） |

---

## プラットフォーム別 推奨環境

| プラットフォーム | 対応形式 | 推奨案内 |
| :--- | :--- | :--- |
| **iOS** | Web (itch.io) のみ | Web（itch.io）でのみプレイ可能です。より快適に遊ぶため、モバイルブラウザよりも **ノートPCやデスクトップPC環境** でのプレイをおすすめします。 |
| **Android** | Web (itch.io) / アプリ (APK) | Web・アプリの両方でプレイ可能ですが、快適な動作と操作性のために **GitHub Releases から APK をインストールしてプレイすることを推奨** します。 |
| **PC (Windows / macOS / Linux)** | Web (itch.io) / Windowsアプリ | 最新のデスクトップブラウザからそのままプレイするか、GitHub Releases から Windows 版をダウンロードして遊べます。 |

---

## スクリーンショットギャラリー

> 各画像をクリックすると元のサイズで表示されます。

<table>
  <tr>
    <td align="center" width="25%">
      <a href="docs/screenshots/chiikawa_home.png">
        <img src="docs/screenshots/chiikawa_home.png" alt="ちいかわの家" width="100%" />
      </a>
      <br />
      <sub>ちいかわの家</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/lobby.png">
        <img src="docs/screenshots/lobby.png" alt="中央広場" width="100%" />
      </a>
      <br />
      <sub>中央広場</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/village1.png">
        <img src="docs/screenshots/village1.png" alt="村の池＆商店街" width="100%" />
      </a>
      <br />
      <sub>村の池＆商店街</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/village2.png">
        <img src="docs/screenshots/village2.png" alt="村の散策 / フリーカメラ" width="100%" />
      </a>
      <br />
      <sub>村の散策 / フリーカメラ</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="25%">
      <a href="docs/screenshots/garden.png">
        <img src="docs/screenshots/garden.png" alt="畑での作物栽培" width="100%" />
      </a>
      <br />
      <sub>畑での作物栽培</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/with_friend.png">
        <img src="docs/screenshots/with_friend.png" alt="友達とひと休み / 洞窟前" width="100%" />
      </a>
      <br />
      <sub>友達とひと休み / 洞窟前</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/chat.png">
        <img src="docs/screenshots/chat.png" alt="ハチワレの家でおしゃべり" width="100%" />
      </a>
      <br />
      <sub>ハチワレの家でおしゃべり</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/myroom.png">
        <img src="docs/screenshots/myroom.png" alt="マイルーム 3Dキャラクター鑑賞" width="100%" />
      </a>
      <br />
      <sub>マイルーム 3Dキャラクター鑑賞</sub>
    </td>
  </tr>
</table>

---

## 操作方法

### Web（PC ブラウザ / itch.io）

- **移動**: `WASD` または方向キー
- **カメラ回転**: マウスドラッグ
- **ズーム**: マウスホイール
- **すべてのインタラクション・UI 操作**: 左クリック・ドラッグ

### Mobile（Android APK / タッチ端末）

- **移動およびすべてのインタラクション**: 画面の **タップ・長押し（ホールド）・ドラッグ**
- **カメラ回転**: 画面ドラッグ
- **ズーム**: ピンチ（2本指での拡大・縮小）

---

## プロジェクト紹介・主な機能

**ChiikawaDays** は **Godot 4** で制作された 3D 村生活シミュレーション・ファンゲームです。パステル調のやさしい 3D の村をのんびり歩き回りながら、仲間たちと交流したり、畑で作物を育てたり、草むしり検定に挑戦したりして、自分だけの村づくりを楽しめます。

- **チャプター・クエスト手帳**: エピソードごとのストーリー進行状況や現在のクエスト目標をひと目で確認し、報酬を受け取れます。
- **友達リスト**: 村の住民とおしゃべりしたりプレゼントを贈ったりして一緒に行動でき、好感度や解放状況を確認できます。
- **インベントリ・草むしり検定・村のデコレーション**: 入手したアイテムや装備を管理し、5級から1級までの草むしり検定に挑戦できるほか、建物・道・柵・オブジェクトを自由に配置して村を飾れます。
- **4段階の作物成長＆完熟時点から起算される収穫猶予期間**: 種をまいて水やりをすると作物が4段階で成長し、完熟段階に到達した時点から収穫猶予期間がカウントされるため、枯れる前にゆとりを持って収穫できます。
- **商店街の多言語看板**: 北の商店街にある各店舗の看板や案内表示が、選択中の言語に合わせて自動で切り替わります。
- **4言語リアルタイム切り替え**: プレイ中でも **韓国語・日本語・英語・中国語** をリアルタイムで切り替えられます。

---

> [!IMPORTANT]
> **著作権およびファンメイド作品に関するお知らせ**
> 本プロジェクトは非営利のファンメイドゲームであり、原作およびキャラクターなどすべての著作権は『ちいかわ』の原作者ナガノ氏および関係権利者に帰属します。
> 権利者様からのご要請があった場合は、速やかに公開停止などの対応を行います。
