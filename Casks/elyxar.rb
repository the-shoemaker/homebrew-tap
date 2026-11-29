# Homebrew cask template. scripts/release.sh fills in VERSION, SHA256 and REPO
# and pushes the result to the tap named in release.config.
cask "elyxar" do
  version "0.1.0"
  sha256 "1f62b2bf4f483b41aef5dcf3942353d6b407a9f16c5e1f5fe5fe0a732802b9f6"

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
  depends_on macos: ">= :sonoma"

  app "Elyxar.app"

  zap trash: [
    "~/Library/Application Support/Elyxar",
    "~/Library/Caches/Elyxar",
    "~/Library/Caches/app.elyxar.Elyxar",
    "~/Library/HTTPStorages/app.elyxar.Elyxar",
    "~/Library/Preferences/app.elyxar.Elyxar.plist",
  ]
end
