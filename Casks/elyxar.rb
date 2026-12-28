# Homebrew cask template. scripts/release.sh fills in VERSION, SHA256 and REPO
# and pushes the result to the tap named in release.config.
cask "elyxar" do
  version "1.1.0"
  sha256 "675b77b05d9c50bce4d45757db72d98f51092b72d8c66677280fc41881ca3832"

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
