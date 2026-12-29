cask "switchblade" do
  version "0.1.3"
  sha256 "e76c158183d2c3a40c91459aa2c5eb68b12b089b4556a2186cf13360b5572201"

  url "https://anoma.ly/release/switchblade/files/e76c158183d2c3a40c91459aa2c5eb68b12b089b4556a2186cf13360b5572201/Switchblade-#{version}-macos-arm64.dmg"
  name "Switchblade"
  desc "Keyboard launcher for apps, files, and clipboard history"
  homepage "https://anoma.ly/switchblade/"

  livecheck do
    url "https://anoma.ly/release/switchblade/desktop/stable.json"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Switchblade.app"
  binary "#{appdir}/Switchblade.app/Contents/MacOS/switchblade"

  uninstall quit: "anomaly.switchblade"

  zap trash: [
    "~/.config/switchblade",
    "~/.local/share/switchblade",
    "~/Library/Caches/anomaly.switchblade",
    "~/Library/Caches/Switchblade",
    "~/Library/HTTPStorages/anomaly.switchblade",
    "~/Library/Preferences/anomaly.switchblade.plist",
    "~/Library/Saved Application State/anomaly.switchblade.savedState",
  ]
end
