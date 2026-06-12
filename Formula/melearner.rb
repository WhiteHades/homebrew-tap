cask "melearner" do
  version "0.1.0"

  on_arm do
    url "https://github.com/WhiteHades/melearner/releases/download/v#{version}/melearner_#{version}_aarch64.dmg"
    sha256 :no_check
  end
  on_intel do
    url "https://github.com/WhiteHades/melearner/releases/download/v#{version}/melearner_#{version}_x64.dmg"
    sha256 :no_check
  end

  name "melearner"
  desc "A native desktop app for learning from your local course library"
  homepage "https://github.com/WhiteHades/melearner"

  livecheck do
    url :url
    strategy :github_latest_release
  end

  app "melearner.app"

  zap trash: [
    "~/Library/Application Support/com.melearner.app",
    "~/Library/Application Support/melearner",
    "~/Library/Preferences/com.melearner.app.plist",
    "~/Library/Saved Application State/com.melearner.app.savedState",
    "~/.local/share/melearner",
    "~/.melearner",
  ]
end
