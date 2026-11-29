cask "dynamite" do
  version "1.0.9"
  sha256 "9df203cf626754dea5994798a8809ca33332a65084e21d9be8e8fadd753b913c"

  url "https://github.com/the-shoemaker/Dynamite/releases/download/v#{version}/Dynamite-18.zip"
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
