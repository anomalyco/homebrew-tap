cask "switchblade" do
  version "0.1.35"
  sha256 arm:          "42860dcdc4b04fb9d3ad2965fa6008478691aed3b66b4eee5d6f683eea8d05b3",
         intel:        "42860dcdc4b04fb9d3ad2965fa6008478691aed3b66b4eee5d6f683eea8d05b3",
         arm64_linux:  "e4feb4ee4d0dc57e5d93a4df84c93894d31a4a14e19eeccc6f7afda67d682170",
         x86_64_linux: "e4feb4ee4d0dc57e5d93a4df84c93894d31a4a14e19eeccc6f7afda67d682170"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/42860dcdc4b04fb9d3ad2965fa6008478691aed3b66b4eee5d6f683eea8d05b3/Switchblade-#{version}-macos-arm64.dmg"

    auto_updates true
    depends_on arch: :arm64
    depends_on macos: :sequoia

    app "Switchblade.app"
    binary "#{appdir}/Switchblade.app/Contents/MacOS/switchblade"

    uninstall quit: "anomaly.switchblade"

    zap trash: [
      "~/.cache/switchblade",
      "~/.config/switchblade",
      "~/.local/share/switchblade",
      "~/Library/Caches/anomaly.switchblade",
      "~/Library/Caches/Switchblade",
      "~/Library/HTTPStorages/anomaly.switchblade",
      "~/Library/Preferences/anomaly.switchblade.plist",
      "~/Library/Saved Application State/anomaly.switchblade.savedState",
    ]
  end
  on_linux do
    url "https://anoma.ly/release/switchblade/files/e4feb4ee4d0dc57e5d93a4df84c93894d31a4a14e19eeccc6f7afda67d682170/switchblade-#{version}-linux-x64.AppImage"

    depends_on arch: :x86_64

    app_image "switchblade-#{version}-linux-x64.AppImage", target: "Switchblade.AppImage"
    binary "switchblade-#{version}-linux-x64.AppImage", target: "switchblade"

    zap trash: [
      "~/.cache/switchblade",
      "~/.config/switchblade",
      "~/.local/share/switchblade",
    ]
  end

  name "Switchblade"
  desc "Keyboard launcher for apps, files, and clipboard history"
  homepage "https://anoma.ly/switchblade/"

  livecheck do
    url "https://anoma.ly/release/switchblade/desktop/stable.json"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end
end
