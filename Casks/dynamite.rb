cask "dynamite" do
  version "1.1.0"
  sha256 "088883d048ef6f7a2946b6082c8110f16b4fac10f8112d86872f289128aa4f5d"

  url "https://github.com/the-shoemaker/Dynamite/releases/download/v#{version}/Dynamite-21.zip"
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
