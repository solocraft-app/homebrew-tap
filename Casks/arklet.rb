cask "arklet" do
  version "0.7.0"
  sha256 "e60e36de6d7626c5c5b61f75f47cdad3c36e5b88c2aa9ec1daa8af304d999d11"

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
