cask "viebtune" do
  version "1.6.0"
  sha256 "cd492f1ff0708ff6ce2674e64f29c2ef54ba5a840c6945b976d688a778f025ee"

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
