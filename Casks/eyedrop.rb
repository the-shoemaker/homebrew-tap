cask "eyedrop" do
  version "1.1.3"
  sha256 "9c061df4b0b3234686fcec197d202b63a9291d5dfeee4b3839234fc510da26ed"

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
