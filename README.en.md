<p align="center">
  <a href="./README.md">한국어</a> · <b>English</b> · <a href="./README.ja.md">日本語</a> · <a href="./README.zh.md">中文</a>
</p>

<h1 align="center">ChiikawaDays</h1>

<p align="center">
  A Godot 4–powered 3D Chiikawa Village Life Simulation Fan Game
</p>

> [!NOTE]
> **Development Notice & Bug Reports**
> This is a **solo-developed project** built with the assistance of AI. Minor issues or bugs may occur during gameplay. If you encounter any problems, please report them via [Google Form](https://forms.gle/xfZRPfXdfHobdAje9) so they can be reviewed and fixed in future updates.

> [!WARNING]
> **Known Issues & Fix Status**
> - **All Platforms:** Slight, intermittent stuttering may still occur during gameplay.
> - **Fixed in v1.1.0:** Resolved unresponsive seed planting on empty farm plots, HUD disappearing after talking to Pochette Armor, top-left HUD stacking overlap, and loading-to-start transition hitching; unified app and web icons. See [Update News (UPDATE.md)](./UPDATE.md#en) for details.

> [!TIP]
> **Recommended Way to Play**
> - **Best Experience:** The web version (itch.io) requires no installation, but browser limitations affect graphics and performance. For the best quality, we recommend installing the **Android (`.apk`) or Windows (`.exe`) version**.
>
> **Android APK Installation Guide**
> - **Samsung Galaxy:** Temporarily turn off **Settings > Security and privacy > Auto Blocker** to install, then **be sure to turn it back on afterward.**
> - **Other Android (Pixel, etc.):** Enable **Allow from this source** when prompted while opening the APK.

<table>
  <tr>
    <td align="center" width="50%">
      <a href="https://html-classic.itch.zone/html/21719657-2999943/index.html?v=1798719287">
        <img src="docs/badges/play_web_en.svg" alt="Play on Web (itch.io)" width="270" />
      </a>
      <br />
      <a href="https://jom1njun.itch.io/chiikawadays"><b>🌐 Play on Web (itch.io) →</b></a>
      <br />
      <sub>PC Browser · iOS (No install needed)</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-mobile.apk">
        <img src="docs/badges/download_android_en.svg" alt="Download Android APK — Mobile / Vulkan" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-mobile.apk"><b>📱 Download Android — Mobile / Vulkan →</b></a>
      <br />
      <sub>Recommended for modern devices (Vulkan · arm64-v8a)</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-gl.apk">
        <img src="docs/badges/download_android_gl_en.svg" alt="Download Android APK — Compatibility / GL" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-android-gl.apk"><b>📱 Download Android — Compatibility / GL →</b></a>
      <br />
      <sub>Alternative for older devices, emulators &amp; swapchain errors</sub>
    </td>
    <td align="center" width="50%">
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-windows-x64.zip">
        <img src="docs/badges/download_windows_en.svg" alt="Download Windows (.zip)" width="270" />
      </a>
      <br />
      <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/ChiikawaDays-v1.1.2-windows-x64.zip"><b>💻 Download Windows (.zip) →</b></a>
      <br />
      <sub>Extract &amp; run ChiikawaDays.exe</sub>
    </td>
  </tr>
</table>

<p align="center">
  <sub>📋 Release notes &amp; SHA-256 checksums: <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest">GitHub Releases (v1.1.2)</a> · <a href="https://github.com/JoM1njun/ChiikawaDays/releases/latest/download/SHA256SUMS.txt">SHA256SUMS.txt</a> · <a href="./UPDATE.md#en">Update News (UPDATE.md)</a></sub>
</p>

---

## Update News

- **Latest Release `v1.1.0`** (`2026-12-30 17:45 KST / 2026-12-30 08:45 UTC`): New Year Fireworks event & Japan New Year event (Joya Bell, mochi pounding, village decor; Korean & Chinese Lunar New Year planned in a future update), new outfits (Sheep costume & 2 Kimonos) plus 5 head-accessory & costume 3D mesh upgrades, 32 daily sub-quests & Quest Notebook revamp, major bug fixes, and unified app/web icons — **[Read full update notes (`UPDATE.md`)](./UPDATE.md#en)**

---

## Build Configuration by Renderer

| Package | Platform | Godot Preset / Renderer | Recommended Use |
| :--- | :--- | :--- | :--- |
| `ChiikawaDays-v1.1.2-android-mobile.apk` | Android (arm64-v8a) | `Android` / **`mobile` (Vulkan)** | Recommended for modern Android devices (best lighting & visuals) |
| `ChiikawaDays-v1.1.2-android-gl.apk` | Android (arm64-v8a) | `Android GL` / **`gl_compatibility` (OpenGL ES)** | Alternative for older devices, emulators, or Vulkan swapchain errors |
| `ChiikawaDays-v1.1.2-windows-x64.zip` | Windows (x64) | `Windows Desktop` / **`mobile` (Vulkan)** | Standalone `ChiikawaDays.exe` (embedded PCK) ZIP package |
| `ChiikawaDays-v1.1.2-web.zip` ([itch.io](https://jom1njun.itch.io/chiikawadays)) | Web (HTML5) | `Web` / **`gl_compatibility` (WebGL 2)** | Instant browser play with unified `icon.png` and cache-busted assets |

---

## Recommended Platforms

| Platform | Available Options | Recommendation |
| :--- | :--- | :--- |
| **iOS** | Web (itch.io) only | Playable via Web (itch.io) only. For a smoother experience, playing on a **laptop or desktop PC** is recommended over a mobile browser. |
| **Android** | Web (itch.io) / App (APK) | Playable via both Web and App, though **installing the APK from GitHub Releases is recommended** for better performance and more comfortable controls. |
| **PC (Windows / macOS / Linux)** | Web (itch.io) / Windows App | Play directly in any modern desktop browser or download the Windows build from GitHub Releases. |

---

## Screenshot Gallery

> Click any screenshot to open the full-resolution image.

<table>
  <tr>
    <td align="center" width="25%">
      <a href="docs/screenshots/chiikawa_home.png">
        <img src="docs/screenshots/chiikawa_home.png" alt="Chiikawa's House" width="100%" />
      </a>
      <br />
      <sub>Chiikawa's House</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/lobby.png">
        <img src="docs/screenshots/lobby.png" alt="Central Village Plaza" width="100%" />
      </a>
      <br />
      <sub>Central Village Plaza</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/village1.png">
        <img src="docs/screenshots/village1.png" alt="Village Pond &amp; Shopping District" width="100%" />
      </a>
      <br />
      <sub>Village Pond &amp; Shopping District</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/village2.png">
        <img src="docs/screenshots/village2.png" alt="Village Exploration / Free Camera" width="100%" />
      </a>
      <br />
      <sub>Village Exploration / Free Camera</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="25%">
      <a href="docs/screenshots/garden.png">
        <img src="docs/screenshots/garden.png" alt="Garden Crop Farming" width="100%" />
      </a>
      <br />
      <sub>Garden Crop Farming</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/with_friend.png">
        <img src="docs/screenshots/with_friend.png" alt="Relaxing with Friends / Cave Entrance" width="100%" />
      </a>
      <br />
      <sub>Relaxing with Friends / Cave Entrance</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/chat.png">
        <img src="docs/screenshots/chat.png" alt="Chatting at Hachiware's House" width="100%" />
      </a>
      <br />
      <sub>Chatting at Hachiware's House</sub>
    </td>
    <td align="center" width="25%">
      <a href="docs/screenshots/myroom.png">
        <img src="docs/screenshots/myroom.png" alt="My Room 3D Character View" width="100%" />
      </a>
      <br />
      <sub>My Room 3D Character View</sub>
    </td>
  </tr>
</table>

---

## Controls

### Web (PC Browser / itch.io)

- **Move**: `WASD` or Arrow keys
- **Rotate Camera**: Mouse drag
- **Zoom**: Mouse wheel
- **All Interactions & UI**: Left-click & drag

### Mobile (Android APK / Touch Devices)

- **Move & All Interactions**: **Touch, hold, and drag** on the screen
- **Rotate Camera**: Drag on the screen
- **Zoom**: Pinch (two-finger zoom in/out)

---

## About & Key Features

**ChiikawaDays** is a cozy 3D village life simulation fan game built with **Godot 4**. Stroll freely through a pastel-toned 3D village, spend time with friends, grow crops in the garden, earn your Weeding License, and decorate your own village.

- **Chapter & Quest Notebook**: Track story chapters, active quest objectives, and claim rewards at a glance.
- **Friends List**: Chat with residents, give gifts, invite friends to hang out with you around town, and track friendships and unlock status.
- **Inventory, Weeding License & Village Decoration**: Manage collected items and gear, take Weeding License exams from Grade 5 up to Grade 1, and freely rearrange buildings, paths, fences, and decorations across the village.
- **4-Stage Crop Growth & Maturity-Based Harvest Grace Period**: Plant seeds and water crops through 4 distinct growth stages. The harvest grace period starts counting only once a crop reaches full maturity, giving you comfortable time to harvest before it wilts.
- **Multilingual Shopping District Signs**: Storefront signboards and markers in the northern shopping district dynamically display in your selected language.
- **Real-Time 4-Language Switching**: Switch seamlessly between **Korean, Japanese, English, and Chinese** at any time during gameplay.

---

> [!IMPORTANT]
> **Copyright & Fan-Made Notice**
> This project is a non-commercial fan-made game. All copyrights to the original work, characters, and related intellectual property belong to Nagano (ナガノ), the original creator of *Chiikawa* (ちいかわ), and the respective rights holders.
> If requested by the rights holders, distribution will be halted and appropriate action will be taken immediately.
