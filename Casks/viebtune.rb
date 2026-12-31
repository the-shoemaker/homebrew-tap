cask "viebtune" do
  version "1.15.0"
  sha256 "e845255de4d5cee375869b8d26f90a3345214eb804f63499c6115d39462ec63e"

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
    "~/Library/Containers/ch.nsbmedia.viebtune.widgets",
    "~/Library/Group Containers/FYFNLYKN86.ch.nsbmedia.viebtune",
    "~/Library/HTTPStorages/ch.nsbmedia.viebtune",
    "~/Library/Preferences/ch.nsbmedia.viebtune.plist",
    "~/Library/Saved Application State/ch.nsbmedia.viebtune.savedState",
  ]
end
