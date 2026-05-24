cask "delta" do
  arch arm: "arm64"

  version "0.1.0"
  sha256 arm: "47029ae1979be6300f54d9c4c7e7a71ce1053ea721d30cd5327cd6f7fa27e09c"

  url "https://github.com/siayush/delta/releases/download/v#{version}/delta-#{version}-#{arch}.dmg"
  name "Delta"
  desc "API Diff Client"
  homepage "https://github.com/siayush/delta"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :big_sur

  app "Delta.app"

  zap trash: [
    "~/Library/Application Support/Delta",
    "~/Library/Logs/Delta",
    "~/Library/Preferences/com.delta.desktop.plist",
    "~/Library/Saved Application State/com.delta.desktop.savedState",
  ]
end
