cask "surfstage" do
  version "0.1.1"
  sha256 "2045133a15ddd3f4a2d4d1d12667a4b49c7a51889b4e2afe90c4787bd1278cbf"

  url "https://releases.surfstage.co/app/#{version}/SurfStage-#{version}.dmg"
  name "SurfStage"
  desc "Native app for GitHub pull requests and reviews"
  homepage "https://surfstage.co/"

  livecheck do
    url "https://releases.surfstage.co/app/stable.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on formula: "gh"
  depends_on macos: ">= :tahoe"

  app "SurfStage.app"

  zap trash: [
    "~/Library/Application Support/app.surfstage.mac",
    "~/Library/Caches/app.surfstage.mac",
    "~/Library/WebKit/app.surfstage.mac",
  ]
end
