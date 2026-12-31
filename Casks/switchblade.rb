cask "switchblade" do
  version "0.1.26"
  sha256 arm:          "3275f2424c1ed845b2ef86a6f738bd6a5f1a2d50526291d272b9d8a9a04e79a0",
         x86_64_linux: "9dfb587d4a49257d7e7b1e9dfb3414bcf83042c8d7c2b66fb8f752314ab25df7"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/3275f2424c1ed845b2ef86a6f738bd6a5f1a2d50526291d272b9d8a9a04e79a0/Switchblade-#{version}-macos-arm64.dmg"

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
  on_linux do
    url "https://anoma.ly/release/switchblade/files/9dfb587d4a49257d7e7b1e9dfb3414bcf83042c8d7c2b66fb8f752314ab25df7/switchblade-#{version}-linux-x64.AppImage"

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
