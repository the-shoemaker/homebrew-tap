cask "eyedrop" do
  version "1.1.0"
  sha256 "3c2fe9c383da4a8e477d7884f134d37b4a5c11788c49d9a9b0edb13dec869d22"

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
