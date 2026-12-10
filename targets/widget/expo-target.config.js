/** @type {import('@bacons/apple-targets').Config} */
module.exports = {
  type: 'widget',
  name: 'DriftlessWidget',
  displayName: 'Driftless',
  bundleIdentifier: '.widget',
  // Live Activities + interactive App Intents require these frameworks.
  frameworks: ['SwiftUI', 'WidgetKit', 'ActivityKit', 'AppIntents'],
  deploymentTarget: '16.4',
};
