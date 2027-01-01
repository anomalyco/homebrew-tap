cask "switchblade" do
  version "0.1.39"
  sha256 arm:          "9fc8e1e5cd87bd8c33c2adb78b034105c6571870641999aea2509ce89237169e",
         intel:        "9fc8e1e5cd87bd8c33c2adb78b034105c6571870641999aea2509ce89237169e",
         arm64_linux:  "39b2bc18998e51a34904322ef92ba67eb9a59897a7f687417687bdb53afc67f7",
         x86_64_linux: "39b2bc18998e51a34904322ef92ba67eb9a59897a7f687417687bdb53afc67f7"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/9fc8e1e5cd87bd8c33c2adb78b034105c6571870641999aea2509ce89237169e/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/39b2bc18998e51a34904322ef92ba67eb9a59897a7f687417687bdb53afc67f7/switchblade-#{version}-linux-x64.AppImage"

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
