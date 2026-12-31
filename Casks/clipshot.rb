cask "clipshot" do
  version "1.0.0"
  sha256 "9fb74c5160bc875abcb79f4e2cc0efae082ee0aceb37e0443d1f94e60d3b20aa"

  url "https://github.com/addozhang/ClipShot/releases/download/v#{version}/ClipShot-#{version}.dmg"
  name "ClipShot"
  desc "Zero-permission native macOS screenshot annotation editor"
  homepage "https://github.com/addozhang/ClipShot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "ClipShot.app"

  zap trash: [
    "~/Library/Preferences/app.solocraft.clipshot.plist",
    "~/Library/Caches/app.solocraft.clipshot",
  ]
end
