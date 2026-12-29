cask "wahoo" do
  version "0.10.4"
  sha256 "a84a8588482a666e34b08bdc907938878a950bfa6190d5321ac7d32796868ee1"

  url "https://github.com/VheissuLabs/Wahoo/releases/download/v#{version}/Wahoo-#{version}.dmg"
  name "Wahoo"
  desc "Tiling window manager for native Spaces"
  homepage "https://github.com/VheissuLabs/Wahoo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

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
