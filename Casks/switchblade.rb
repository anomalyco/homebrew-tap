cask "switchblade" do
  version "0.1.38"
  sha256 arm:          "af24f9a454f68406d594a8cb8ad3a753aa747a49b93af8ad23c42cf1a8c29927",
         intel:        "af24f9a454f68406d594a8cb8ad3a753aa747a49b93af8ad23c42cf1a8c29927",
         arm64_linux:  "ee0e35f2826e1936f6414ba05e53a73ce9385b57ab7dc79fa57e1a9cab0993d8",
         x86_64_linux: "ee0e35f2826e1936f6414ba05e53a73ce9385b57ab7dc79fa57e1a9cab0993d8"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/af24f9a454f68406d594a8cb8ad3a753aa747a49b93af8ad23c42cf1a8c29927/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/ee0e35f2826e1936f6414ba05e53a73ce9385b57ab7dc79fa57e1a9cab0993d8/switchblade-#{version}-linux-x64.AppImage"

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
