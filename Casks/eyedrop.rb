cask "eyedrop" do
  version "1.1.4"
  sha256 "8345cfcfdb3b93c7375a80af94c10e037620013c9688f386a0721e3dee16311b"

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
