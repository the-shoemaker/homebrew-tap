cask "dynamite" do
  version "1.2.4"
  sha256 "e0b82a225ee3ceae4aee59be8912685b557dd00cbae549699e7f4cea61bc960f"

  url "https://github.com/the-shoemaker/Dynamite/releases/download/v#{version}/Dynamite-26.zip"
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
