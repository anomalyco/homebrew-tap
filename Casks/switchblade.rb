cask "switchblade" do
  version "0.1.44"
  sha256 arm:          "733a3de30534fa7f7357ea8ff924375f6ce94a136071263db696813eb9a77b24",
         intel:        "733a3de30534fa7f7357ea8ff924375f6ce94a136071263db696813eb9a77b24",
         arm64_linux:  "5f83c2b469862ecbff6129e561a73c4bcb1aac4f0514cf12825da112e9cb184d",
         x86_64_linux: "5f83c2b469862ecbff6129e561a73c4bcb1aac4f0514cf12825da112e9cb184d"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/733a3de30534fa7f7357ea8ff924375f6ce94a136071263db696813eb9a77b24/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/5f83c2b469862ecbff6129e561a73c4bcb1aac4f0514cf12825da112e9cb184d/switchblade-#{version}-linux-x64.AppImage"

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
