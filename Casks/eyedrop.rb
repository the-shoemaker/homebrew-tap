cask "eyedrop" do
  version "1.1.2"
  sha256 "96a5874472a8c5f45bcc6baeb2c608cf7b2abc8f2830649259e6ec620128b580"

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
