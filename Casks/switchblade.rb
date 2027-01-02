cask "switchblade" do
  version "0.1.43"
  sha256 arm:          "edc16842e42ba62656b1013ef39d11f854269f9b859a1bbb2c00d9a54e68c356",
         intel:        "edc16842e42ba62656b1013ef39d11f854269f9b859a1bbb2c00d9a54e68c356",
         arm64_linux:  "98aad289a65f9090c012a1f8297a1c4501a0c27971fcd9c4a1602c96e68c53aa",
         x86_64_linux: "98aad289a65f9090c012a1f8297a1c4501a0c27971fcd9c4a1602c96e68c53aa"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/edc16842e42ba62656b1013ef39d11f854269f9b859a1bbb2c00d9a54e68c356/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/98aad289a65f9090c012a1f8297a1c4501a0c27971fcd9c4a1602c96e68c53aa/switchblade-#{version}-linux-x64.AppImage"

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
