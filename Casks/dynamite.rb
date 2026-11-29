cask "dynamite" do
  version "1.0.10"
  sha256 "0e4825648d3e86ba11f4889bae0bdfc2a2dbca8f827e60022032623e909cc5a4"

  url "https://github.com/the-shoemaker/Dynamite/releases/download/v#{version}/Dynamite-19.zip"
  name "Dynamite"
  desc "Compact, animated Mac status updates in the notch or a floating pill"
  homepage "https://github.com/the-shoemaker/Dynamite"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dynamite.app"

  uninstall quit: "com.dan.dynomite"

  zap trash: [
    "~/Library/Caches/com.dan.dynomite",
    "~/Library/HTTPStorages/com.dan.dynomite",
    "~/Library/Preferences/com.dan.dynomite.plist",
  ]
end
