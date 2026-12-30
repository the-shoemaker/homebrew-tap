cask "dynamite" do
  version "1.2.2"
  sha256 "c152c7ff636a66a25afcd96bac1e6d40664299439977b46a22e031a6b9441a84"

  url "https://github.com/the-shoemaker/Dynamite/releases/download/v#{version}/Dynamite-24.zip"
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
