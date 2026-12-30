cask "bleed" do
  version "0.1.0-alpha.11"
  sha256 "3e39631fca96c3e87e4afdd72d0d6888ad735a8a0aec2c535ac944707ef1a8f0"

  url "https://anoma.ly/release/bleed/files/3e39631fca96c3e87e4afdd72d0d6888ad735a8a0aec2c535ac944707ef1a8f0/Bleed-#{version}-macos-arm64.zip"
  name "Bleed"
  desc "Design and image editor for layout, photos, shaders, and code"
  homepage "https://bleed.build/"

  livecheck do
    url "https://anoma.ly/release/bleed/desktop/stable.json"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Bleed.app"
  binary "#{appdir}/Bleed.app/Contents/Helpers/bleed"

  uninstall quit: "build.bleed.desktop"

  zap trash: [
    "~/Library/Application Support/Bleed",
    "~/Library/Caches/build.bleed.desktop",
    "~/Library/HTTPStorages/build.bleed.desktop",
    "~/Library/Preferences/build.bleed.desktop.plist",
    "~/Library/Saved Application State/build.bleed.desktop.savedState",
  ]
end
