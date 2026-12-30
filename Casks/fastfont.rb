cask "fastfont" do
  version "1.0.0"
  sha256 "0cbfa3f3a33383afd70bbbeac72b04777a20e5477d46b135233d7281754c7edb"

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
