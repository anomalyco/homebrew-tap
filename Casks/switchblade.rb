cask "switchblade" do
  version "0.1.36"
  sha256 arm:          "3a7a58712fc6b9bbac0f0bd07fa1d158ccfec4703c11f057e01c4cf2ab09f3dc",
         intel:        "3a7a58712fc6b9bbac0f0bd07fa1d158ccfec4703c11f057e01c4cf2ab09f3dc",
         arm64_linux:  "061dd312a4ab674881dc7f65aaef35ba6f95a7f2fc5a57b1a6993d23c11b7219",
         x86_64_linux: "061dd312a4ab674881dc7f65aaef35ba6f95a7f2fc5a57b1a6993d23c11b7219"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/3a7a58712fc6b9bbac0f0bd07fa1d158ccfec4703c11f057e01c4cf2ab09f3dc/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/061dd312a4ab674881dc7f65aaef35ba6f95a7f2fc5a57b1a6993d23c11b7219/switchblade-#{version}-linux-x64.AppImage"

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
