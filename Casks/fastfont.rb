cask "fastfont" do
  version "1.1.0"
  sha256 "566adafcbff0f38e5d300c8c01035e239509e0a249d1c0d07adcdb5d97dccc97"

  url "https://github.com/the-shoemaker/FastFont/releases/download/v#{version}/FastFont-#{version}.zip"
  name "FastFont"
  desc "Font manager with Google Fonts built in"
  homepage "https://github.com/the-shoemaker/FastFont"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "FastFont.app"

  zap trash: [
    "~/Library/Application Support/FastFont",
    "~/Library/Caches/ch.fastfont.FastFont",
    "~/Library/Fonts/FastFont",
    "~/Library/HTTPStorages/ch.fastfont.FastFont",
    "~/Library/Preferences/ch.fastfont.FastFont.plist",
    "~/Library/Saved Application State/ch.fastfont.FastFont.savedState",
  ]
end
