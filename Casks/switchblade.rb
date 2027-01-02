cask "switchblade" do
  version "0.1.45"
  sha256 arm:          "c995b3673674a3417c770c672ba590339cacbe040517e644cbd56294a79b5d3e",
         intel:        "c995b3673674a3417c770c672ba590339cacbe040517e644cbd56294a79b5d3e",
         arm64_linux:  "8b5cf613cf05b15f4be8111c6d63491d9282344e01dfeefc04d8496a85eae024",
         x86_64_linux: "8b5cf613cf05b15f4be8111c6d63491d9282344e01dfeefc04d8496a85eae024"

  on_macos do
    url "https://anoma.ly/release/switchblade/files/c995b3673674a3417c770c672ba590339cacbe040517e644cbd56294a79b5d3e/Switchblade-#{version}-macos-arm64.dmg"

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
    url "https://anoma.ly/release/switchblade/files/8b5cf613cf05b15f4be8111c6d63491d9282344e01dfeefc04d8496a85eae024/switchblade-#{version}-linux-x64.AppImage"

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
