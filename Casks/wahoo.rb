cask "wahoo" do
  version "0.10.5"
  sha256 "b7f2625bae38fd2f7199730833abf07f92cb443263fb4ff2fbe7f3252dff3e0e"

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
