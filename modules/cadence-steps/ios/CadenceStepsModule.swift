import CoreMotion
import ExpoModulesCore

/**
 * 实测步频数据源（v1.2），与 Android 同构：只上报「本次 start() 以来的累计步数 +
 * 最后更新的墙钟时间」，步频由 JS 侧滑动窗口统一推导。
 *
 * CMPedometer 首次请求或 startUpdates 时系统自动弹「运动与健身」授权（文案来自
 * Info.plist 的 NSMotionUsageDescription）；拒绝后不再上报。
 * 更新节奏由系统决定（约每 1–3 秒一次批量步数）。
 */
public class CadenceStepsModule: Module {
  private let pedometer = CMPedometer()
  private let stateLock = NSLock()
  private var active = false
  private var sessionGeneration = 0

  public func definition() -> ModuleDefinition {
    Name("CadenceSteps")

    Events("onSteps")

    Function("isSupported") { () -> Bool in
      CMPedometer.isStepCountingAvailable()
    }

    AsyncFunction("hasPermission") { () -> Bool in
      CMPedometer.authorizationStatus() == .authorized
    }

    AsyncFunction("requestPermission") { (promise: Promise) in
      guard CMPedometer.isStepCountingAvailable() else {
        promise.resolve(false)
        return
      }
      switch CMPedometer.authorizationStatus() {
      case .authorized:
        promise.resolve(true)
      case .denied, .restricted:
        promise.resolve(false)
      case .notDetermined:
        // CMPedometer has no standalone request API; a minimal query triggers
        // the system Motion & Fitness prompt and resolves after the user decides.
        let now = Date()
        self.pedometer.queryPedometerData(from: now.addingTimeInterval(-1), to: now) { _, _ in
          promise.resolve(CMPedometer.authorizationStatus() == .authorized)
        }
      @unknown default:
        promise.resolve(false)
      }
    }

    Function("start") {
      self.begin()
    }

    Function("stop") {
      self.end()
    }

    OnDestroy {
      self.end()
    }
  }

  private func begin() {
    end()
    guard CMPedometer.isStepCountingAvailable() else { return }
    stateLock.lock()
    active = true
    sessionGeneration &+= 1
    let gen = sessionGeneration
    stateLock.unlock()

    pedometer.startUpdates(from: Date()) { [weak self] data, error in
      guard let self = self, error == nil, let data = data else { return }
      self.stateLock.lock()
      let shouldEmit = self.active && self.sessionGeneration == gen
      self.stateLock.unlock()
      guard shouldEmit else { return }
      self.sendEvent("onSteps", [
        "steps": data.numberOfSteps.intValue,
        "timestampMs": data.endDate.timeIntervalSince1970 * 1000,
      ])
    }
  }

  private func end() {
    stateLock.lock()
    let wasActive = active
    active = false
    sessionGeneration &+= 1
    stateLock.unlock()
    if wasActive {
      pedometer.stopUpdates()
    }
  }
}
