cask "surfstage" do
  version "0.4.0"
  sha256 "5dfce7562cb4172c22acd6b0aed48e1408b1e724175f72aa349f37d7989231f0"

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
