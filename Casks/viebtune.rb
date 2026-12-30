cask "viebtune" do
  version "1.9.3"
  sha256 "3c2bd8c9dab31892cc12c8c7d89cc120e061ed24b96dbf95af12e027b891c9a7"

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
