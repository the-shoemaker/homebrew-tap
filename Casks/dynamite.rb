cask "dynamite" do
  version "1.2.3"
  sha256 "e37dfb4a6aaa1f9e45342631c24f99e7031ab635dd474dfadb35686909cf2378"

  url "https://github.com/the-shoemaker/Dynamite/releases/download/v#{version}/Dynamite-25.zip"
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
