cask "arklet" do
  version "0.4.0"
  sha256 "f0b5ded7e1e3bccd3e8d40dc6acb1a4a809e73ed24e8b9733429d15da3c2a5d1"

  url "https://downloads.arklet.app/Arklet-#{version}.dmg"
  name "Arklet"
  desc "Encrypted incremental cold backups powered by restic"
  homepage "https://arklet.app/"

  livecheck do
    url "https://downloads.arklet.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Arklet.app"

  zap trash: [
    "~/Library/Application Support/Arklet",
    "~/Library/Caches/app.arklet.Arklet",
    "~/Library/HTTPStorages/app.arklet.Arklet",
    "~/Library/Preferences/app.arklet.Arklet.plist",
    "~/Library/Saved Application State/app.arklet.Arklet.savedState",
  ]
end
