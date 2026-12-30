cask "viebview" do
  version "1.25.3"
  sha256 "b4626bad57a3cad0aab98222c32357e7fac4b4916603b88f8ac306a542f09690"

  url "https://github.com/the-shoemaker/viebView/releases/download/v#{version}/viebView-#{version}.zip"
  name "viebView"
  desc "Player for the films and shows on your Plex or Jellyfin server"
  homepage "https://nsbmedia.ch/apps/viebview"

  livecheck do
    url "https://github.com/the-shoemaker/viebView"
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "viebView.app"

  uninstall quit: "ch.nsbmedia.viebview"

  zap trash: [
    "~/Library/Application Support/viebView",
    "~/Library/Caches/ch.nsbmedia.viebview",
    "~/Library/HTTPStorages/ch.nsbmedia.viebview",
    "~/Library/HTTPStorages/ch.nsbmedia.viebview.binarycookies",
    "~/Library/Preferences/ch.nsbmedia.viebview.plist",
    "~/Library/Saved Application State/ch.nsbmedia.viebview.savedState",
    "~/Library/WebKit/ch.nsbmedia.viebview",
  ]
end
