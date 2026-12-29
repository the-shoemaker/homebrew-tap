cask "viebtune" do
  version "1.7.0"
  sha256 "da3f553cdbf66ad0816285313ee4dba4938d31e6d6077deac03d74e46f8f4cda"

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
