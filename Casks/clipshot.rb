cask "clipshot" do
  version "1.1.0"
  sha256 "d8ea7e76daa52de99ce1c51fcf20d00b53e999d39e57eafe301ec28caf89d195"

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
