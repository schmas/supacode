import Testing

@testable import SupacodeSettingsShared
@testable import supacode

struct OpenWorktreeActionTests {
  @Test func menuOrderIncludesExpectedWorkspaceActions() {
    let settingsIDs = OpenWorktreeAction.menuOrder.map(\.settingsID)

    #expect(settingsIDs.contains("android-studio"))
    #expect(settingsIDs.contains("antigravity"))
    #expect(settingsIDs.contains("antigravity-ide"))
    #expect(settingsIDs.contains("intellij"))
    #expect(settingsIDs.contains("rubymine"))
    #expect(settingsIDs.contains("rustrover"))
    #expect(settingsIDs.contains("vscode-insiders"))
    #expect(settingsIDs.contains("warp"))
    #expect(settingsIDs.contains("webstorm"))
    #expect(settingsIDs.contains("pycharm"))
  }

  @Test func antigravityIDEIsDistinctFromAgentApp() {
    #expect(OpenWorktreeAction.antigravityIDE.title == "Antigravity IDE")
    #expect(OpenWorktreeAction.antigravityIDE.settingsID == "antigravity-ide")
    #expect(OpenWorktreeAction.antigravityIDE.bundleIdentifier == "com.google.antigravity-ide")
    #expect(OpenWorktreeAction.antigravity.bundleIdentifier == "com.google.antigravity")
    #expect(OpenWorktreeAction.antigravityIDE.bundleIdentifier != OpenWorktreeAction.antigravity.bundleIdentifier)
  }

  @Test func antigravityIDEIsInEditorPriority() {
    #expect(OpenWorktreeAction.editorPriority.contains(.antigravityIDE))
  }

  @Test func jetBrainsIDEsHaveCorrectBundleIdentifiers() {
    #expect(OpenWorktreeAction.androidStudio.bundleIdentifier == "com.google.android.studio")
    #expect(OpenWorktreeAction.intellij.bundleIdentifier == "com.jetbrains.intellij")
    #expect(OpenWorktreeAction.webstorm.bundleIdentifier == "com.jetbrains.WebStorm")
    #expect(OpenWorktreeAction.pycharm.bundleIdentifier == "com.jetbrains.pycharm")
    #expect(OpenWorktreeAction.rubymine.bundleIdentifier == "com.jetbrains.rubymine")
    #expect(OpenWorktreeAction.rustrover.bundleIdentifier == "com.jetbrains.rustrover")
  }

  @Test func jetBrainsIDEsAreInEditorPriority() {
    let editors = OpenWorktreeAction.editorPriority
    #expect(editors.contains(.androidStudio))
    #expect(editors.contains(.intellij))
    #expect(editors.contains(.webstorm))
    #expect(editors.contains(.pycharm))
    #expect(editors.contains(.rubymine))
    #expect(editors.contains(.rustrover))
  }
}
