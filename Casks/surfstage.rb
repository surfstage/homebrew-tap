cask "surfstage" do
  version "0.3.0"
  sha256 "8d05ac0dc5b7363369fcf20301b39dcd2c2e13124fcc6f457df5997ade921a89"

  url "https://releases.surfstage.co/downloads/SurfStage-#{version}.dmg"
  name "SurfStage"
  desc "Native app for GitHub pull requests and reviews"
  homepage "https://surfstage.co/"

  livecheck do
    url "https://releases.surfstage.co/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on formula: "gh"
  depends_on macos: :tahoe

  app "SurfStage.app"

  zap trash: [
    "~/Library/Application Support/SurfStage",
    "~/Library/Caches/app.surfstage.mac",
    "~/Library/HTTPStorages/app.surfstage.mac",
    "~/Library/HTTPStorages/app.surfstage.mac.binarycookies",
    "~/Library/Preferences/app.surfstage.mac.plist",
  ]
end
