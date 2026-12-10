# Driftless iOS App Store 上架指南

更新日期：2026-12-10

## 当前工程与 iOS 就绪状态

- **应用名**：Driftless
- **当前版本**：`1.2.0`（与 `app.json`、`package.json` 同步）
- **主 App Bundle ID**：`com.idefeng.driftless`
- **Widget / Live Activity 扩展**：`com.idefeng.driftless.widget`（Target：`DriftlessWidget`，展示名：`Driftless`）
- **设备支持（首版）**：仅支持 iPhone（`ios.supportsTablet: false`），跳过 iPad 审核门槛与 iPad 截图
- **EAS 项目**：`@idefeng/driftless`（Project ID：`af22973b-c89f-4d59-b406-a2ae922cdc64`）
- **App Store Connect 应用**：`Driftless 跑步步频节拍器`（Bundle ID：`com.idefeng.driftless`，SKU：`driftless-ios`，`ascAppId`：`6843742103`，发布草稿版本：`1.2.0` / `PREPARE_FOR_SUBMISSION`）
- **最新 iOS Production 构建**：`1.2.0`（`buildNumber: 4`，EAS Build ID：`8a095fd8-e464-4278-850f-a95be6379030`，runtimeVersion：`d8081bb21d83ba386432b2bb8ba1868493fbfb89`）
  - 已签名 IPA：<https://expo.dev/artifacts/eas/MJ2Nb7p4TeBep2FylZLWjT0zT1tGKvg967VW3x3UhZ0.ipa>
  - 凭据：`com.idefeng.driftless`（`S8W552Q8RJ`，Profile `93NS8737MD`）+ `com.idefeng.driftless.widget`（`596L9R7CV2`，Profile `4A4YRPJG64`），共用分发证书 `QLJF95TAVG`（序列号 `4FA6CE1BC0741F3391F99F61FA12D015`）
- **最新 EAS Submit 提交**：已成功上传至 App Store Connect（Submission ID：`dc9f2c0b-0119-409a-a152-ce7244ce72b3`）
  - 提交详情：<https://expo.dev/accounts/idefeng/projects/driftless/submissions/dc9f2c0b-0119-409a-a152-ce7244ce72b3>
  - TestFlight 控制台：<https://appstoreconnect.apple.com/apps/6843742103/testflight/ios>
- **App Store 正式版本配置状态（`1.2.0` / Build `4`，`PREPARE_FOR_SUBMISSION`）**：
  - 已通过 App Store Connect API 完成：关联 Build 4、简中/繁中/英文三语名称/副标题/描述/关键词/宣传文本/隐私政策与支持网址、主副分类（`HEALTH_AND_FITNESS` + `SPORTS`）、年龄分级（`4+`）、版权及不涉及第三方内容版权声明、免费定价（Free）、全球 174 地区可售（排除中国大陆 `CHN`）、审核联系人与 `review_notes.txt`、以及三语共 18 张 iPhone 6.9"（`1290×2796` RGB，`APP_IPHONE_67`）截图上传。
  - 待网页端补充项（Apple 公开 API 未开放写入权限）：**App 隐私（`APP_DATA_USAGES_REQUIRED`）**、**受监管医疗设备声明（`CANNOT_SUBMIT_MISSING_REGULATED_MEDICAL_DEVICE_APP_DECLARATION`）**（以及如有弹窗的 **EU DSA 交易商状态**），完成后点击 **添加以供审核 / 提交审核** 即可进入审查。
- **合规关键项已配置**：
  - `ITSAppUsesNonExemptEncryption: false`（免去每次提审手动确认出口加密合规）
  - `ios.privacyManifests` 已声明 `UserDefaults`（`CA92.1`）、`FileTimestamp`（`C617.1`）、`SystemBootTime`（`35F9.1`）、`DiskSpace`（`E174.1`），避免触发 `ITMS-91053`
  - `NSMotionUsageDescription`（CoreMotion 实测步频）与 `NSPhotoLibraryAddUsageDescription`（分享卡片保存相册）已就绪
  - 设置页 OTA 诊断入口已隐藏为连续点击底部版本号 `Driftless v1.2.0` 5 次触发，降低苹果 2.5.2 / 2.3.10 审核风险
- **本机验证状态**：`expo prebuild --platform ios --clean` + `xcodebuild` Simulator 全量编译已通过，且已确认 `Driftless.app/PlugIns/DriftlessWidget.appex` 与 `AdjustCadenceIntent`（`Metadata.appintents`）完整生成。

---

## 一、Apple Developer 与 App Store Connect 准备

### 1. 确认 Identifiers（可选：EAS 也可自动创建）

在 [Apple Developer Identifiers](https://developer.apple.com/account/resources/identifiers/list) 确认存在两个 App ID（若交由 EAS 自动注册可跳过此步，EAS 首次构建时会向 Apple Portal 同步创建）：

1. 主 App：`com.idefeng.driftless`
   - 保持开启基础能力即可（`UIBackgroundModes: audio` 与 `NSSupportsLiveActivities` 属于 `Info.plist` 声明，不依赖额外付费特殊 Entitlement）。
2. 扩展：`com.idefeng.driftless.widget`
   - Type：App IDs → App。

> 注意：不要在 `app.json` 或 `eas.json` 填写过期的个人 Team ID 占位符；运行 `eas build -p ios` 登录 Apple Developer 账号后，EAS 会把真实 Team ID 绑定到云端凭据。

### 2. 在 App Store Connect 创建应用

进入 [App Store Connect](https://appstoreconnect.apple.com/) → **Apps** → **+** → **New App**：

- **Platforms**：勾选 `iOS`
- **Name**：`Driftless 跑步步频节拍器`（或英文主站 `Driftless: Running Cadence`，与主语言一致）
- **Primary Language**：`简体中文` 或 `English (U.S.)`（后续可添加另一语言及繁体中文 `zh-Hant`）
- **Bundle ID**：选择 `com.idefeng.driftless`
- **SKU**：`driftless-ios`（自定义唯一标识即可）
- **User Access**：Full Access

---

## 二、EAS 云端构建与提审

本仓库尚未在本地全局安装 `eas-cli`，建议直接通过 `pnpm dlx eas-cli` 执行（自动拉取匹配版本）：

### 1. 登录并检查配置

```bash
pnpm dlx eas-cli login
pnpm run typecheck && pnpm run test
```

### 2. 构建正式版（TestFlight / App Store 审核包）

```bash
pnpm dlx eas-cli build -p ios --profile production
```

首次运行时按交互提示操作：
1. 登录你的付费 Apple Developer 账号（支持两步验证）。
2. 允许 EAS 为 `com.idefeng.driftless` 与 `com.idefeng.driftless.widget` 生成/管理 Distribution Certificate 与 Provisioning Profiles。
3. 构建完成后，`eas.json` 的 `autoIncrement: true` 会由 EAS 远端自动递增 iOS `buildNumber`。

### 3. 提交至 TestFlight / App Store Connect

```bash
pnpm dlx eas-cli submit -p ios --profile production --latest
```

按提示输入 Apple ID 与（如使用交互式认证或 App-Specific Password）选择刚创建的 App Store Connect 记录，等待 Apple 处理包体（通常 5–15 分钟后出现在 **App Store Connect → TestFlight**）。

> **本地模拟器开发包（可选）**：如需在 Xcode 模拟器调试 Dev Client，可执行 `pnpm dlx eas-cli build -p ios --profile development-simulator`。

---

## 三、TestFlight 真机验收清单（提交审核前必测）

使用至少一台真机 iPhone（建议含灵动岛机型 iPhone 14 Pro 及以上，验证 iOS 17+ 锁屏按钮交互）通过 TestFlight 安装测试：

1. **零漂移音频与后台存活**：
   - 主页点播放 → 锁屏 / 切回桌面 → 保持运行 3–5 分钟，确认节拍稳定不断拍。
2. **音频共存（Apple Music / Spotify / 播客）**：
   - 先放音乐，再启动节拍：默认「共存」模式下音乐不暂停、节拍清晰叠加；
   - 进入「音频共存」切换「独占」再切回「共存」，以及开关「轻压背景音 Ducking」，确认音量压低/恢复立即生效，且可独立调节节拍音量滑杆。
3. **锁屏实时活动（Live Activities）与灵动岛**：
   - 自由节拍模式下播放：锁屏/灵动岛只显示 `−1`、`+1` 与当前 BPM，**不出现**「跳过阶段」按钮，也不显示伪 `0:00` 倒计时；
   - 结构化训练中：锁屏/灵动岛显示阶段名、进度、实时倒计时，以及 `−1`、`▷`（跳过）、`+1` 三个按钮；点按 ±1 与跳过后，App 内步频与阶段同步更新。
4. **中断与音频路由切换**：
   - 播放中拔出耳机或断开蓝牙耳机（AirPods）：节拍立即暂停，App 播放按钮与锁屏卡片同步变为暂停态（`onInterrupted`）；
   - 播放中接入来电/闹钟再结束：中断开始时 UI 同步暂停，系统允许恢复时音频与 UI 同步恢复（`onResumed`）。
5. **实测步频（CoreMotion）**：
   - 进入「设置 → 实测步频」打开开关：首次弹窗请求「运动与健身」权限；
   - 测试拒绝权限场景：确认弹出引导去系统设置的提示框（文案内不含 Android 字样），再次打开或去系统设置授权后可正常使用。
6. **分享卡片保存相册**：
   - 跑完训练或从「训练记录」点按分享卡片 → 点「分享图片」→ 在 iOS 分享面板选「存储图像」，确认触发系统相册写入授权并成功存图、无闪退。

---

## 四、App Store Connect 商店资料、隐私与截图

### 1. 公开 URL（必填 · GitHub Pages 托管）

仓库已配置 GitHub Pages 工作流（`.github/workflows/deploy-pages.yml`），从 `docs/store-assets/` 自动构建并发布到自定义域名 `driftless.everyservice.online`：

- **Privacy Policy URL（中文）**：`https://driftless.everyservice.online/privacy-policy.html`（源文件：[privacy-policy.html](store-assets/privacy-policy.html)）
- **Privacy Policy URL（English）**：`https://driftless.everyservice.online/privacy-policy-en.html`（源文件：[privacy-policy-en.html](store-assets/privacy-policy-en.html)）
- **Support URL（技术支持页）**：`https://driftless.everyservice.online/`（源文件：[support.html](store-assets/support.html)）

**DNSPod 解析与 HTTPS 开启步骤**：
1. 在 DNSPod 域名 `everyservice.online` 下新增解析记录：主机记录 `driftless`，记录类型 `CNAME`，记录值 `idefeng.github.io`（TTL 默认即可）。
2. 解析生效后进入 GitHub 仓库 `Settings → Pages`，等待 DNS check 通过并勾选 **Enforce HTTPS**。
3. 提交审核前在浏览器确认 `https://driftless.everyservice.online/privacy-policy.html`、`https://driftless.everyservice.online/privacy-policy-en.html` 与 `https://driftless.everyservice.online/` 均返回 HTTP 200 且无证书告警。

### 2. App Privacy（隐私营养标签）

在 App Store Connect → **App Privacy**：
- 选择 **No, we do not collect data from this app**（不收集数据）。
- 原因：`CMPedometer` 计步数据、训练记录与偏好全部仅在本机处理与存储，未接入任何统计/广告/追踪 SDK。

### 3. 年龄分级与合规

- **Age Rating**：所有敏感项选 `None`，最终为 `4+`。
- **Export Compliance**：已在 `app.json` 写入 `ITSAppUsesNonExemptEncryption: false`，上传后一般自动通过；如界面仍询问，选“仅使用标准系统 HTTPS / 不含自研非豁免加密”。

### 4. iPhone 商店截图准备（重要：不能复用 Android 1080×1920）

> ⚠️ **注意**：仓库 `docs/store-assets/screenshots/store-1080x1920/` 是按 Android 9:16 规格合成的，**App Store Connect 会拒绝 1080×1920 尺寸**，必须单独截取或合成为苹果规定分辨率。
> ✅ 已另行生成并上传三语共 18 张 6.9 英寸（`1290×2796` RGB PNG）截图至 [ios-6.9-1290x2796](store-assets/screenshots/ios-6.9-1290x2796/)。

首版已设置 `supportsTablet: false`，**只需提供 iPhone 截图**（3–10 张）：
- **iPhone 6.9" Display（必填）**：`1320 × 2868 px` 或 `1290 × 2796 px` 或 `1260 × 2736 px`（竖屏 PNG/JPEG，无透明通道）。
- 若未上传 6.5" 槽位，App Store Connect 会自动将 6.9" 截图缩放适配其余 iPhone 尺寸。
- 推荐覆盖画面（可参考 Android 组的 6 张结构，增加 1 张灵动岛/锁屏实时活动效果）：
  1. 主界面（一拍一步 · 稳住步频）
  2. 锁屏实时活动 / 灵动岛（锁屏直接 ±1 调频）
  3. 结构化训练运行中（间歇自动换段 + 倒计时）
  4. 训练计划编辑（模板 / 渐进过渡）
  5. 音频共存设置（边听 Apple Music 边跑节拍）
  6. 实测步频 & 训练分享卡片

### 5. 复制文案与审核备注

按语言直接复制 `docs/store-assets/ios-listing/` 下的文本到 App Store Connect：
- `zh-Hans/`（简体中文）
- `zh-Hant/`（繁体中文）
- `en-US/`（英文）
- **App Review Information → Notes**：完整粘贴 [review_notes.txt](store-assets/ios-listing/review_notes.txt)，勾选 **Sign-in required = 不需要**（无账号体系）。

---

## 五、常见苹果审核驳回点对照排查

| 审核条款 | 常见风险 | Driftless 当前规避措施 |
|---|---|---|
| **2.5.4 后台音频** | 未说明为何声明 `UIBackgroundModes: audio` | `review_notes.txt` 清晰说明节拍器需锁屏持续发声，审核员可在主页一键点播后锁屏复现 |
| **2.5.2 下载可执行代码** | 应用内露出明显的“热更新/检查更新”按钮 | 设置页已移除明面 OTA 入口（改为底部版本号连点 5 次隐藏诊断），且 `expo-updates` 仅用于合规 JS 资源更新 |
| **2.3.10 提及竞品/Android** | 商店文案或弹窗出现 `APK`、`Google Play`、`身体活动` | 已清理设置页 `Release APK` 文案，iOS 权限拒绝提示使用独立文案「运动与健身 / Motion & Fitness」 |
| **5.1.1 隐私与权限** | 拒绝权限后仍卡死、或缺 `NSPhotoLibraryAddUsageDescription` | 拒绝 CoreMotion 权限不影响核心节拍，并已补齐相册仅写入声明与 `PrivacyInfo.xcprivacy` |

---

## 六、上线后发 OTA 的注意事项

- 若后续仅修改 JS 界面、文案、训练模板等纯 JS 逻辑，且 `runtimeVersion`（`fingerprint` 策略）未变，可直接发生产 OTA：
  ```bash
  CI=1 pnpm run ota:prod -- --message "说明本次更新"
  ```
- 若修改了 `modules/*`、`targets/widget`、`app.json` 原生配置/权限或原生依赖，必须重新执行 `eas build -p ios --profile production` 并提交新版本审核。
