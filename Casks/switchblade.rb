cask "switchblade" do
  version "0.1.37"
  sha256 arm:          "e1e0720523178c6cb4182ea402c09256c08c00ab480558db1b0d4ee8af2cfa75",
         intel:        "e1e0720523178c6cb4182ea402c09256c08c00ab480558db1b0d4ee8af2cfa75",
         arm64_linux:  "b4af4cdf792fbd3fc6baacf9ee5866d21cb11d26905ab882aedb82a2066b0d15",
         x86_64_linux: "b4af4cdf792fbd3fc6baacf9ee5866d21cb11d26905ab882aedb82a2066b0d15"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/e1e0720523178c6cb4182ea402c09256c08c00ab480558db1b0d4ee8af2cfa75/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/b4af4cdf792fbd3fc6baacf9ee5866d21cb11d26905ab882aedb82a2066b0d15/switchblade-#{version}-linux-x64.AppImage"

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
