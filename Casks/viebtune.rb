cask "viebtune" do
  version "1.8.0"
  sha256 "1399bab981241dfec2c5ebf7f326fbd9d982cae6cda6784a00db5d3347c4e5e2"

  url "https://github.com/the-shoemaker/viebTune/releases/download/v#{version}/viebTune-#{version}.zip"
  name "viebTune"
  desc "Music player for your own Plex or Jellyfin server"
  homepage "https://github.com/the-shoemaker/viebTune"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "viebTune.app"

  zap trash: [
    "~/Library/Application Support/viebTune",
    "~/Library/Caches/ch.nsbmedia.viebtune",
    "~/Library/HTTPStorages/ch.nsbmedia.viebtune",
    "~/Library/Preferences/ch.nsbmedia.viebtune.plist",
    "~/Library/Saved Application State/ch.nsbmedia.viebtune.savedState",
  ]
end
