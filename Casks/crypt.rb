cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.5"
  sha256 arm:   "ef91e3c96ef140c8a57bc9ea7640c8cf2dbc427f9ba689d9940ed5450fef7a87",
         intel: "dd834156fa488db31474d3cbb008b4403bac32550b465a9a6e66f8f55bd6726d"

  on_arm do
    url "https://anoma.ly/release/crypt/files/ef91e3c96ef140c8a57bc9ea7640c8cf2dbc427f9ba689d9940ed5450fef7a87/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/dd834156fa488db31474d3cbb008b4403bac32550b465a9a6e66f8f55bd6726d/Crypt-macos-#{arch}.dmg"
  end

  name "Crypt"
  desc "Fast, private email app"
  homepage "https://anoma.ly/crypt/"

  livecheck do
    url "https://anoma.ly/release/crypt/desktop/stable.json"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Crypt.app"
  binary "#{appdir}/Crypt.app/Contents/Helpers/inboxctl"

  uninstall quit: "ly.anoma.inbox"

  zap trash: [
    "~/Library/Application Support/ly.anoma.inbox",
    "~/Library/Caches/ly.anoma.inbox",
    "~/Library/HTTPStorages/ly.anoma.inbox",
    "~/Library/Preferences/ly.anoma.inbox.plist",
    "~/Library/Saved Application State/ly.anoma.inbox.savedState",
  ]
end
