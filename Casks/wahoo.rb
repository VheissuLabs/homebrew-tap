cask "wahoo" do
  version "0.8.1"
  sha256 "cf5ef1f7bdf5e424ad00f55ce31d4e23e4831c22536ec5ec929695cf3a85f7d9"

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
