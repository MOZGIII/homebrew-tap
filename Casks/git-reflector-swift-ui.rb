# The version and the checksum are written by `.github/workflows/update-formula.yml`, for a
# release of the app; the rest is written by hand.
cask "git-reflector-swift-ui" do
  version "0.1.0"
  sha256 "2aae0f4ed24b9593cccd691dbb9c1f063b8583042fdd76740764f227cf3a5c51"

  url "https://github.com/MOZGIII/git-reflector-swift-ui/releases/download/v#{version}/Git-Reflector-#{version}-macos-arm64.zip"
  name "Git Reflector"
  desc "App for git-reflector: its transfers, prompts, unknown keys and metrics"
  homepage "https://github.com/MOZGIII/git-reflector-swift-ui"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  # The app shows what a reflector on this Mac does, and does nothing without one.
  depends_on formula: "MOZGIII/tap/git-reflector"
  depends_on macos: :golden_gate

  app "Git Reflector.app"

  uninstall quit: "com.github.mozgiii.git-reflector-swift-ui"

  zap trash: [
    "~/Library/Application Scripts/com.github.mozgiii.git-reflector-swift-ui.activity",
    "~/Library/Containers/com.github.mozgiii.git-reflector-swift-ui.activity",
    "~/Library/Preferences/com.github.mozgiii.git-reflector-swift-ui.plist",
  ]

  caveats <<~EOS
    The app is not signed by a developer Apple knows, nor notarized, so macOS won't start it
    the first time: open it once, then allow it under Privacy & Security in System Settings,
    with "Open Anyway".
  EOS
end
