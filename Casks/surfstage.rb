cask "surfstage" do
  version "0.5.1"
  sha256 "7486469e3b776a8644696a8f78181531268ae50f13d2d0d9d6dccdec7b258bd8"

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
  binary "#{appdir}/SurfStage.app/Contents/Helpers/surfstage"

  zap trash: [
    "~/Library/Application Support/SurfStage",
    "~/Library/Caches/app.surfstage.mac",
    "~/Library/HTTPStorages/app.surfstage.mac",
    "~/Library/HTTPStorages/app.surfstage.mac.binarycookies",
    "~/Library/Preferences/app.surfstage.mac.plist",
  ]
end
