cask "isocast" do
  version "0.0.19"
  sha256 "fd4f79f87484a3ffafa4d4c0fc7b1bacd1543f6a34037eae4e66badecdbb2d8a"

  url "https://anoma.ly/release/isocast/files/#{sha256}/Isocast-#{version}-arm64.dmg"
  name "Isocast"
  desc "Screen recorder and streaming app with per-source ISO recording"
  homepage "https://isocast.com/"

  livecheck do
    url "https://anoma.ly/release/isocast/desktop/stable.json"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Isocast.app"
  binary "#{appdir}/Isocast.app/Contents/MacOS/isocast"

  uninstall quit: "dev.isocast.release"

  zap trash: [
    "~/Library/Application Support/Isocast",
    "~/Library/Caches/dev.isocast.isocastd",
    "~/Library/Caches/dev.isocast.release",
    "~/Library/HTTPStorages/dev.isocast.release",
    "~/Library/HTTPStorages/dev.isocast.release.binarycookies",
    "~/Library/Logs/Isocast",
    "~/Library/Preferences/dev.isocast.app.plist",
    "~/Library/Preferences/dev.isocast.isocastd.plist",
    "~/Library/Preferences/dev.isocast.release.plist",
    "~/Library/Saved Application State/dev.isocast.release.savedState",
  ]
end
