cask "dynamite" do
  version "1.2.1"
  sha256 "3ebc73bf68044d7ff1f65c3ed7495cc8635ecd54ea180c62037639eea9e3281f"

  url "https://github.com/the-shoemaker/Dynamite/releases/download/v#{version}/Dynamite-23.zip"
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
