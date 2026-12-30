# Homebrew cask template. scripts/release.sh fills in VERSION, SHA256 and REPO
# and pushes the result to the tap named in release.config.
cask "elyxar" do
  version "1.1.3"
  sha256 "4e7dc588bb3f8ffe020f86d5cc04d5d2902b74b616e3bf4f4414e5264125c7ef"

  url "https://github.com/the-shoemaker/Elyxar/releases/download/v#{version}/Elyxar-#{version}.zip"
  name "Elyxar"
  desc "Time-synced lyrics for whatever is playing"
  homepage "https://github.com/the-shoemaker/Elyxar"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Elyxar.app"

  zap trash: [
    "~/Library/Application Support/Elyxar",
    "~/Library/Caches/app.elyxar.Elyxar",
    "~/Library/Caches/Elyxar",
    "~/Library/HTTPStorages/app.elyxar.Elyxar",
    "~/Library/Preferences/app.elyxar.Elyxar.plist",
  ]
end
