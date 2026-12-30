cask "fastfont" do
  version "0.3.0"
  sha256 "bba22114bb62dc4c0446ac32460280d2f9214237a6555638d8507e68b477e800"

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
