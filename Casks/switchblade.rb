cask "switchblade" do
  version "0.1.40"
  sha256 arm:          "d33fddf2b34306c3c9ad9d3f07b008e8b394598c25a7b1452a0f246936f452b1",
         intel:        "d33fddf2b34306c3c9ad9d3f07b008e8b394598c25a7b1452a0f246936f452b1",
         arm64_linux:  "84fc039233bd7e82df0c43bbadbb44679a146f7713bb380aa77151ba68b5cebb",
         x86_64_linux: "84fc039233bd7e82df0c43bbadbb44679a146f7713bb380aa77151ba68b5cebb"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/d33fddf2b34306c3c9ad9d3f07b008e8b394598c25a7b1452a0f246936f452b1/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/84fc039233bd7e82df0c43bbadbb44679a146f7713bb380aa77151ba68b5cebb/switchblade-#{version}-linux-x64.AppImage"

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
