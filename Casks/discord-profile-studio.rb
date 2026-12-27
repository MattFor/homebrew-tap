cask "discord-profile-studio" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "f4351c5284c76af694f546354657e9c66c0fa80c347ba2d418a0dd8178bfd03e",
         intel: "857b2ac13f022c9ccd695bdac442885e3ef402231fe3f6e97e581f1db99e39eb"

  url "https://github.com/MattFor/discord-profile-studio/releases/download/v#{version}/Discord-Profile-Studio-macos-#{arch}.dmg"
  name "Discord Profile Studio"
  desc "Design, save and switch Discord profiles"
  homepage "https://dps.mattfor.com/"

  depends_on :macos

  app "Discord Profile Studio.app"
  binary "#{appdir}/Discord Profile Studio.app/Contents/MacOS/dps"

  uninstall quit: "com.mattfor.discord-profile-studio"

  zap trash: [
    "~/Library/Application Support/discord-profile-studio",
    "~/Library/Caches/discord-profile-studio",
    "~/Library/Logs/discord-profile-studio",
  ]

  caveats <<~EOS
    macOS does not know the publisher. After the first start, allow the app under
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
