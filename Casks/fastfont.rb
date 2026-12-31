cask "fastfont" do
  version "1.2.0"
  sha256 "d7596c1a1eac4cbe9863ddf21029366f83c8e2be10f44193adce217a191a85e3"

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
