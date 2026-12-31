<p align="center">
  <a href="./README.md">한국어</a> · <a href="./README.en.md">English</a> · <a href="./README.ja.md">日本語</a> · <b>中文</b>
</p>

<h1 align="center">ChiikawaDays</h1>

<p align="center">
  基于 Godot 4 制作的 3D 吉伊卡哇村庄生活模拟同人游戏
</p>

> [!NOTE]
> **开发说明与问题反馈**
> 本项目是借助 AI 进行的**个人独立开发项目**。游玩过程中可能会出现一些小问题或 Bug，如您发现任何异常，欢迎通过 [Google Form](https://forms.gle/ctVN2osbcHyX3mHH8) 反馈，我们会参考您的报告在后续更新中逐步修复。

> [!WARNING]
> **当前已知问题与修复进度**
> - **全平台通用：** 游玩过程中仍可能出现轻微的间歇性卡顿现象。
> - **v1.1.0 已修复：** 修复空菜地播种无响应、与小包盔甲先生对话后 HUD 消失、左上角 HUD 重叠及加载切换卡顿问题，并统一应用与网页端图标，详情请查看[更新动态（UPDATE.md）](./UPDATE.md#zh)。

> [!TIP]
> **推荐游玩方式说明**
> 网页版（itch.io）无需安装即可轻松体验，但受限于浏览器环境，画质与整体表现会有所差异。**为了获得最佳的画面质量与流畅的游玩体验，建议尽可能下载安装 Android（.apk）或 Windows（.exe）版本进行游玩。**
> **Android（三星 Galaxy）APK 安装指南**
> 如果从 GitHub 下载的 `.apk` 文件被拦截无法安装，请在 Galaxy 手机中前往 **设置 > 安全和隐私 > 自动拦截程序**，暂时关闭该功能后再进行安装。
> **为了您的设备安全，安装完成后请务必重新开启该功能。**
> 其他 Android 设备（如 Pixel 等）在打开 APK 时，按提示开启**允许来自此来源的应用**即可安装。

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://html-classic.itch.zone/html/21719657-2999943/index.html?v=1798719287">
        <img src="docs/badges/play_web_zh.svg" alt="网页版游玩 (itch.io)" width="270" />
      </a>
      <br />
      <a href="https://jom1njun.itch.io/chiikawadays"><b>🌐 在网页版（itch.io）立即游玩 →</b></a>
      <br />
      <sub>PC 浏览器 · iOS（无需安装）</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-mobile.apk">
        <img src="docs/badges/download_android_zh.svg" alt="Android 下载 — Mobile / Vulkan" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-mobile.apk"><b>📱 Android 下载 — Mobile / Vulkan →</b></a>
      <br />
      <sub>推荐新款设备（Vulkan · arm64-v8a）</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-gl.apk">
        <img src="docs/badges/download_android_gl_zh.svg" alt="Android 下载 — Compatibility / GL" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-gl.apk"><b>📱 Android 下载 — Compatibility / GL →</b></a>
      <br />
      <sub>旧设备 · 模拟器 · 交换链报错时备选</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-windows-x64.zip">
        <img src="docs/badges/download_windows_zh.svg" alt="Windows 下载 (.zip)" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-windows-x64.zip"><b>💻 Windows 下载（.zip） →</b></a>
      <br />
      <sub>解压后运行 ChiikawaDays.exe</sub>
    </td>
  </tr>
</table>

<p align="center">
  <sub>📋 查看完整发布说明与 SHA-256 校验值：<a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest">GitHub Releases (v1.1.2)</a> · <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/SHA256SUMS.txt">SHA256SUMS.txt</a> · <a href="./UPDATE.md#zh">更新动态 (UPDATE.md)</a></sub>
</p>

---

## 更新动态

- **最新版本 `v1.1.0`**（`2026-12-30 17:45 KST / 2026-12-30 08:45 UTC`）：新增新年烟花活动与日本新年活动（除夜之钟·捣年糕·新年装饰／韩国与中国春节将于后续更新推出）、新增服装（羊毛衣·和服 2 款）并全面升级 5 款头饰及服装 3D 模型、新增 32 项每日支线任务与任务手账改版、修复多项主要 Bug 并统一应用/网页图标 — **[查看完整更新说明（`UPDATE.md`）](./UPDATE.md#zh)**

---

## 各渲染器构建配置

| 构建包 | 平台 | Godot 预设 / 渲染器 | 适用说明 |
| :--- | :--- | :--- | :--- |
| `ChiikawaDays-v1.1.2-android-mobile.apk` | Android (arm64-v8a) | `Android` / **`mobile` (Vulkan)** | 推荐新款 Android 设备（最佳光照与画质） |
| `ChiikawaDays-v1.1.2-android-gl.apk` | Android (arm64-v8a) | `Android GL` / **`gl_compatibility` (OpenGL ES)** | 旧设备、模拟器或出现 Vulkan 交换链异常时备选 |
| `ChiikawaDays-v1.1.2-windows-x64.zip` | Windows (x64) | `Windows Desktop` / **`mobile` (Vulkan)** | 内嵌 PCK 的独立 `ChiikawaDays.exe` 压缩包 |
| `ChiikawaDays-v1.1.2-web.zip` ([itch.io](https://jom1njun.itch.io/chiikawadays)) | Web (HTML5) | `Web` / **`gl_compatibility` (WebGL 2)** | 无需安装即可浏览器游玩（统一 `icon.png` 并防缓存冲突） |

---

## 各平台推荐游玩环境

| 平台 | 支持方式 | 推荐说明 |
| :--- | :--- | :--- |
| **iOS** | 仅支持网页版 (itch.io) | 仅可通过网页版（itch.io）游玩；为了获得更流畅的体验，建议优先使用 **笔记本电脑或台式 PC 等桌面设备**，而非手机浏览器。 |
| **Android** | 网页版 (itch.io) / 应用 (APK) | 同时支持网页版与应用端游玩，但为获得更佳的性能与操作体验，**推荐从 GitHub Releases 下载并安装 APK 游玩**。 |
| **PC (Windows / macOS / Linux)** | 网页版 (itch.io) / Windows 应用 | 可在主流桌面浏览器中直接畅玩，也可从 GitHub Releases 下载 Windows 版本体验。 |

---

## 游戏截图画廊

> 点击任意图片即可查看原始高清大图。

<table>
  <tr>
    <td align="center" width="25%">
      <a href="docs/screenshots/chiikawa_home.png">
        <img src="docs/screenshots/chiikawa_home.png" alt="吉伊卡哇的家" width="100%" />
      </a>
      <br />
      <sub>吉伊卡哇的家</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/lobby.png">
        <img src="docs/screenshots/lobby.png" alt="中央村庄广场" width="100%" />
      </a>
      <br />
      <sub>中央村庄广场</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/village1.png">
        <img src="docs/screenshots/village1.png" alt="村庄池塘与商业街" width="100%" />
      </a>
      <br />
      <sub>村庄池塘与商业街</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/village2.png">
        <img src="docs/screenshots/village2.png" alt="漫步村庄 / 自由视角" width="100%" />
      </a>
      <br />
      <sub>漫步村庄 / 自由视角</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="25%">
      <a href="docs/screenshots/garden.png">
        <img src="docs/screenshots/garden.png" alt="菜园作物种植" width="100%" />
      </a>
      <br />
      <sub>菜园作物种植</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/with_friend.png">
        <img src="docs/screenshots/with_friend.png" alt="与朋友小憩 / 洞窟前" width="100%" />
      </a>
      <br />
      <sub>与朋友小憩 / 洞窟前</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/chat.png">
        <img src="docs/screenshots/chat.png" alt="在小八家聊天" width="100%" />
      </a>
      <br />
      <sub>在小八家聊天</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/myroom.png">
        <img src="docs/screenshots/myroom.png" alt="我的房间 3D 角色展示" width="100%" />
      </a>
      <br />
      <sub>我的房间 3D 角色展示</sub>
    </td>
  </tr>
</table>

---

## 操作说明

### Web（PC 浏览器 / itch.io）

- **移动**：`WASD` 或方向键
- **视角旋转**：鼠标拖拽
- **缩放**：鼠标滚轮
- **所有交互与 UI 操作**：鼠标左键点击 / 拖拽

### Mobile（Android APK / 触控设备）

- **移动及所有交互**：通过屏幕 **点击、长按、拖拽** 操作
- **镜头旋转**：屏幕拖拽
- **缩放**：双指捏合缩放

---

## 项目简介与主要功能

**ChiikawaDays** 是一款使用 **Godot 4** 开发的 3D 村庄生活模拟同人游戏。你可以在柔和粉彩风格的 3D 村庄中自由漫步，与小伙伴们交流互动、在菜园种植作物、挑战除草检定，并按自己的喜好装扮村庄。

- **章节与任务手账**：一目了然地查看各章节剧情进度与当前任务目标，并领取奖励。
- **好友列表**：与村里的伙伴聊天、赠送礼物、结伴同行，并查看好感度与解锁状态。
- **背包 · 除草资格证 · 村庄装扮**：管理收集到的道具与装备，挑战 5 级至 1 级除草资格证考试，还可自由摆放建筑、道路、围栏与景观装饰。
- **4 阶段作物生长与成熟后起算收获宽限期**：播种浇水后作物会经历 4 个生长阶段；收获宽限期从作物完全成熟时才开始计算，让你在枯萎前能够从容采收。
- **商业街多语言招牌**：北部商业街的各店铺招牌与指示牌会根据当前所选语言自动切换显示。
- **4 种语言实时切换**：游玩过程中可随时实时切换 **韩语 · 日语 · 英语 · 中文**。

---

> [!IMPORTANT]
> **版权及同人作品声明**
> 本项目为非营利同人自制游戏，原作及角色等所有版权均归《吉伊卡哇（ちいかわ）》原作者 Nagano（ナガノ）及相关版权方所有。
> 如版权方提出要求，将立即停止发布并配合处理。
