cask "discord-profile-studio" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "a0135fd38d94b6e71f21e63074989f67c6e6577d5ffc20dde2af586dd4a8a171",
         intel: "4cbbb9057a7ec7dc04b560f70fd7d9196285d822515aa7c131570e0e051e5def"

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
