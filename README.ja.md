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
> **現在確認されている問題（修正予定）**
> - **Android（Compatibility / GL）:** 家の中に入った際に、照明や色味が正常に表示されない問題があります。
> - **Web（itch.io）:** 韓国語・日本語・中国語の表示が正常にサポートされていない問題があります。
> - **共通:** プレイ中に時折、動作が少し引っかかる（カクつく）現象があります。

> [!TIP]
> **推奨プレイ環境のご案内**
> Web版（itch.io）はインストール不要で手軽に遊べますが、ブラウザ環境の制約によりグラフィックや全体のクオリティ・動作に差が出ます。**より美しいグラフィックと快適なプレイを楽しむため、可能な限り Android（.apk）または Windows（.exe）版をインストールしてプレイすることをおすすめします。**
> **Android（Galaxy）APK インストール案内**
> GitHubからダウンロードした `.apk` のインストールがブロックされる場合は、Galaxyの設定で **設定 > セキュリティおよびプライバシー > 自動ブロッカー** を一時的にオフにしてからインストールしてください。
> **セキュリティ保護のため、インストール完了後は必ず該当機能を再びオンに戻してください。**
> その他のAndroid端末（Pixelなど）では、APKを開いた際の案内に従って**この提供元のアプリを許可**をオンにしてインストールしてください。

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://jom1njun.itch.io/chiikawadays">
        <img src="docs/badges/play_web_ja.svg" alt="Webでプレイ (itch.io)" width="270" />
      </a>
      <br />
      <a href="https://jom1njun.itch.io/chiikawadays"><b>🌐 Web（itch.io）で今すぐプレイ →</b></a>
      <br />
      <sub>PCブラウザ・iOS（インストール不要）</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.0.2-android-mobile.apk">
        <img src="docs/badges/download_android_ja.svg" alt="Android ダウンロード — Mobile / Vulkan" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.0.2-android-mobile.apk"><b>📱 Android ダウンロード — Mobile / Vulkan →</b></a>
      <br />
      <sub>最新端末推奨（Vulkan・arm64-v8a）</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.0.2-android-gl.apk">
        <img src="docs/badges/download_android_gl_ja.svg" alt="Android ダウンロード — Compatibility / GL" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.0.2-android-gl.apk"><b>📱 Android ダウンロード — Compatibility / GL →</b></a>
      <br />
      <sub>旧端末・エミュレータ・スワップエラー時の代替版</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.0.2-windows-x64.zip">
        <img src="docs/badges/download_windows_ja.svg" alt="Windows ダウンロード (.zip)" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.0.2-windows-x64.zip"><b>💻 Windows ダウンロード（.zip） →</b></a>
      <br />
      <sub>解凍して ChiikawaDays.exe を実行</sub>
    </td>
  </tr>
</table>

<p align="center">
  <sub>📋 リリースノート・SHA-256 チェックサム一覧: <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest">GitHub Releases (v1.0.2)</a> · <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/SHA256SUMS.txt">SHA256SUMS.txt</a></sub>
</p>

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
