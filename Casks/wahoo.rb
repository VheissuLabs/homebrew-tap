cask "wahoo" do
  version "0.3.4"
  sha256 "49ceeb0a3f3e143aa1a94d5f6886c2e63d233577eaedc54e82b788c08ca5225c"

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
