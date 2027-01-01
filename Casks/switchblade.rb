cask "switchblade" do
  version "0.1.42"
  sha256 arm:          "0fbedbdfb0e8df11b1ce3115c3e38b76d4063207b243f9d7d14a90450b945af5",
         intel:        "0fbedbdfb0e8df11b1ce3115c3e38b76d4063207b243f9d7d14a90450b945af5",
         arm64_linux:  "7031f4b887737daf37c1119c4aa3820bf5ff59dad88dafe39e983d3f4f5b538b",
         x86_64_linux: "7031f4b887737daf37c1119c4aa3820bf5ff59dad88dafe39e983d3f4f5b538b"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/0fbedbdfb0e8df11b1ce3115c3e38b76d4063207b243f9d7d14a90450b945af5/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/7031f4b887737daf37c1119c4aa3820bf5ff59dad88dafe39e983d3f4f5b538b/switchblade-#{version}-linux-x64.AppImage"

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
