cask "isocast" do
  version "0.0.18"
  sha256 "b5e65b55375c2125c4966efdfe1322321609219adf0d49ab07b199ca354c2f26"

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
