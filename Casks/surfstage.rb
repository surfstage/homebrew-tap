cask "surfstage" do
  version "0.4.1"
  sha256 "cdd0ed53e4d16a423601e17c851a89f9c2583a791e5e52014fb0a0f19a265257"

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
