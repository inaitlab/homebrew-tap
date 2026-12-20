cask "wifi-lanes" do
  version "1.1.1"
  sha256 "d5f877aaa4a995b498e294ffbf94c817f397cc95f90c50b98a899e377764dc9e"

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
