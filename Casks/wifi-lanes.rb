cask "wifi-lanes" do
  version "1.1"
  sha256 "1805d883a8832535f3c11ff37e9ba2223054989733c11f5080d293c62dcc64dd"

  url "https://github.com/inaitlab/wifilanes/releases/download/v#{version}/WiFiLanes-#{version}.dmg"
  name "WiFi Lanes"
  desc "Menu bar Wi-Fi channel advisor"
  homepage "https://github.com/inaitlab/wifilanes"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "WiFi Lanes.app"
  binary "#{appdir}/WiFi Lanes.app/Contents/Resources/wifi-lanes"

  zap trash: [
    "~/Library/Preferences/io.github.inaitlab.wifilanes.plist",
    "~/Library/Saved Application State/io.github.inaitlab.wifilanes.savedState",
  ]
end
