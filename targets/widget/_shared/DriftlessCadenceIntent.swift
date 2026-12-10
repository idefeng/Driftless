import Foundation
import AppIntents

private let driftlessCadenceActionName = Notification.Name("DriftlessCadenceAction")

/// Interactive Live Activity control (±1 / skip). Compiled into both the main app
/// target and the widget extension via `@bacons/apple-targets` `_shared` so
/// `appintentsmetadataprocessor` indexes it in the app bundle and `perform()`
/// executes inside the app process, forwarding actions to `CadenceLiveModule`.
@available(iOS 17.0, *)
public struct AdjustCadenceIntent: LiveActivityIntent {
  public static let title: LocalizedStringResource = "Adjust Cadence"

  @Parameter(title: "Action")
  public var action: String

  public init() {}

  public init(_ action: String) {
    self.action = action
  }

  public func perform() async throws -> some IntentResult {
    NotificationCenter.default.post(
      name: driftlessCadenceActionName,
      object: nil,
      userInfo: ["action": action]
    )
    return .result()
  }
}
