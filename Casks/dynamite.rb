cask "dynamite" do
  version "1.2.0"
  sha256 "44612caeff0570e6c6fdc6caced4ffd81fedbcae84af3dda729d4986c69339c2"

  url "https://github.com/the-shoemaker/Dynamite/releases/download/v#{version}/Dynamite-22.zip"
  name "Dynamite"
  desc "Compact, animated status updates in the notch or a floating pill"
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
    "~/Library/Application Support/Dynamite",
    "~/Library/Caches/com.dan.dynomite",
    "~/Library/HTTPStorages/com.dan.dynomite",
    "~/Library/Preferences/com.dan.dynomite.plist",
  ]
end
