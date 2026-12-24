cask "wahoo" do
  version "0.8.0"
  sha256 "ef16d281d8f4e51a2698c9605c23ca743590795f1b38d8d97afaa7bb62230890"

  url "https://github.com/VheissuLabs/Wahoo/releases/download/v#{version}/Wahoo-#{version}.dmg"
  name "Wahoo"
  desc "Tiling window manager for native Spaces"
  homepage "https://github.com/VheissuLabs/Wahoo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Wahoo.app"

  uninstall quit: "com.vheissulabs.wahoo"

  # Leave the portable configuration and any links to a dotfiles repository intact.
  zap trash: [
    "~/Library/Caches/com.vheissulabs.wahoo",
    "~/Library/Logs/Wahoo.log",
    "~/Library/Preferences/com.vheissulabs.wahoo.plist",
    "~/Library/Saved Application State/com.vheissulabs.wahoo.savedState",
  ]
end
