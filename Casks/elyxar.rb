# Homebrew cask template. scripts/release.sh fills in VERSION, SHA256 and REPO
# and pushes the result to the tap named in release.config.
cask "elyxar" do
  version "1.0.1"
  sha256 "8c9e31a97462a65b95e6b9b47858bbd70c719dab1011863118bb093f0cc3a875"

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
