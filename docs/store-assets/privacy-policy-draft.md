# Driftless 隐私政策说明（双端同步版）

生效日期：2026年6月30日
更新日期：2026年12月7日
运营主体：idefeng
联系邮箱：changdefeng06@gmail.com

> 面向用户与商店审核的正式 HTML 版本位于：
> - 中文：[privacy-policy.html](privacy-policy.html)
> - 英文：[privacy-policy-en.html](privacy-policy-en.html)

## 我们收集的信息

Driftless 当前版本不要求注册账号，不收集姓名、手机号、邮箱、通讯录、定位、照片、麦克风、摄像头、心率或 Apple Health / 健康档案信息。

应用仅在设备本地保存：
- 训练设置（目标步频、音色选择、音频共存/Ducking 设置、屏幕常亮、语言与视觉模式）；
- 自定义训练计划与阶段设置；
- 可选的实测步频数据与本地训练记录（最近 300 条，满 1 分钟自动记录，仅在用户主动开启「实测步频」后读取系统计步器）。

所有数据仅在设备本地计算与存储，不会上传到服务器，不包含任何广告、统计或跨 App 追踪 SDK。

## 权限使用说明（iOS / Android）

- **运动与健身 / 身体活动权限**（iOS `NSMotionUsageDescription` / Android `ACTIVITY_RECOGNITION`）：仅在设置中主动开启「实测步频」后申请，用于在播放节拍期间读取设备计步器累计步数并计算实时步频与跟随率。
- **后台音频播放**（iOS `UIBackgroundModes: audio` / Android `FOREGROUND_SERVICE_MEDIA_PLAYBACK`）：用于在锁屏、熄屏或切换应用后持续输出零漂移节拍声，支持与音乐/播客共存混音。
- **实时活动 / 通知控制**（iOS `NSSupportsLiveActivities` / Android `POST_NOTIFICATIONS`）：用于在锁屏与灵动岛/通知中显示当前步频、阶段倒计时以及 ±1 / 跳过阶段控制。
- **照片库仅写入权限**（iOS `NSPhotoLibraryAddUsageDescription`）：仅在用户通过系统分享面板点击「存储图像」保存训练分享卡片时写入相册，不读取任何已有照片。

## 信息存储与删除

- 训练设置与训练记录均保存于用户设备本地，可在「训练记录」页长按删除单条或一键清空，也可通过系统设置撤销权限或卸载 App 清除全部本地数据。

## 联系我们

如对隐私政策有疑问，请通过以下邮箱联系：changdefeng06@gmail.com
