cask "switchblade" do
  version "0.1.41"
  sha256 arm:          "395db89262f40c769108623bb2da11b7f21d9887f45d91e6e2a5c34fe8dbcace",
         intel:        "395db89262f40c769108623bb2da11b7f21d9887f45d91e6e2a5c34fe8dbcace",
         arm64_linux:  "7bb60bdebb6fbf9c3bf564214cfab86a6a7ca93a0b2e05574d50e3cc209d8391",
         x86_64_linux: "7bb60bdebb6fbf9c3bf564214cfab86a6a7ca93a0b2e05574d50e3cc209d8391"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/395db89262f40c769108623bb2da11b7f21d9887f45d91e6e2a5c34fe8dbcace/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/7bb60bdebb6fbf9c3bf564214cfab86a6a7ca93a0b2e05574d50e3cc209d8391/switchblade-#{version}-linux-x64.AppImage"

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
