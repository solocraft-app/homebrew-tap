cask "arklet" do
  version "0.6.2"
  sha256 "51e8ed5eeb237ac9452c007a2165e5c15cd32113ece5357c6e985a9e36d48be3"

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
