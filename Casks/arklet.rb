cask "arklet" do
  version "0.6.1"
  sha256 "6d8cd844a7a5e60e0614c22229614660119bba18cfe1d463991d7ba3d0ee91b6"

  url "https://downloads.arklet.app/Arklet-#{version}.dmg"
  name "Arklet"
  desc "Encrypted incremental cold backups powered by restic"
  homepage "https://arklet.app/"

  livecheck do
    url "https://downloads.arklet.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Arklet.app"

  zap trash: [
    "~/Library/Application Support/Arklet",
    "~/Library/Caches/app.arklet.Arklet",
    "~/Library/HTTPStorages/app.arklet.Arklet",
    "~/Library/Preferences/app.arklet.Arklet.plist",
    "~/Library/Saved Application State/app.arklet.Arklet.savedState",
  ]
end
