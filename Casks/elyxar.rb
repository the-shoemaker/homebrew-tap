# Homebrew cask template. scripts/release.sh fills in VERSION, SHA256 and REPO
# and pushes the result to the tap named in release.config.
cask "elyxar" do
  version "1.0.0"
  sha256 "6b7315409ab5aa45d2bddf25077bd4da1a89fd5b574d70e86e1a49ebe51015a7"

  url "https://github.com/the-shoemaker/Elyxar/releases/download/v#{version}/Elyxar-#{version}.zip"
  name "Elyxar"
  desc "Time-synced lyrics for whatever is playing on your Mac"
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
    "~/Library/Caches/Elyxar",
    "~/Library/Caches/app.elyxar.Elyxar",
    "~/Library/HTTPStorages/app.elyxar.Elyxar",
    "~/Library/Preferences/app.elyxar.Elyxar.plist",
  ]
end
