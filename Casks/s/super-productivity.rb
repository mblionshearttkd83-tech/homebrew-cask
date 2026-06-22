cask "super-productivity" do
  arch arm: "arm64", intel: "x64"

  version "18.12.1"
  sha256 arm:   "caa234648378f20b4dce27926a52e3ad6b0b1cd18110cc3766d5ca7201f52889",
         intel: "c971d55f6e574b40318946e2b4797cf6692c7611aab232114d1c94d22962c7fb"

  url "https://github.com/super-productivity/super-productivity/releases/download/v#{version}/superProductivity-#{arch}.dmg",
      verified: "github.com/super-productivity/super-productivity/"
  name "Super Productivity"
  desc "To-do list and time tracker"
  homepage "https://super-productivity.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Super Productivity.app"

  zap trash: [
    "~/Library/Application Support/superProductivity",
    "~/Library/Logs/superProductivity",
    "~/Library/Preferences/com.super-productivity.app.plist",
    "~/Library/Saved Application State/com.super-productivity.app.savedState",
  ]
end
