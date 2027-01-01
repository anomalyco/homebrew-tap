cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.7"
  sha256 arm:   "0731b269bc290b8ee656c98f78dde68a9487b019ffbbb3d5c40139a126150a5e",
         intel: "046f8dfe0be3189081b05d0388faa6798eca5d488047f887f2ffae681d3e8e01"

  on_arm do
    url "https://anoma.ly/release/crypt/files/0731b269bc290b8ee656c98f78dde68a9487b019ffbbb3d5c40139a126150a5e/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/046f8dfe0be3189081b05d0388faa6798eca5d488047f887f2ffae681d3e8e01/Crypt-macos-#{arch}.dmg"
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
