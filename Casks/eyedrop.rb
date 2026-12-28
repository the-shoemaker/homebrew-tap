cask "eyedrop" do
  version "1.1.1"
  sha256 "7ad46f18062b20781652960ebc12a5a07d15ad89f36a1cf92ee46dcfcc973a99"

  url "https://github.com/the-shoemaker/EyeDrop/releases/download/v#{version}/EyeDrop-#{version}.zip"
  name "EyeDrop"
  desc "Colour picker with a pixel loupe, history and contrast checker"
  homepage "https://github.com/the-shoemaker/EyeDrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "EyeDrop.app"

  zap trash: [
    "~/Library/Application Support/EyeDrop",
    "~/Library/Caches/app.eyedrop.EyeDrop",
    "~/Library/HTTPStorages/app.eyedrop.EyeDrop",
    "~/Library/Preferences/app.eyedrop.EyeDrop.plist",
  ]
end
