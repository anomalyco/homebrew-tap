cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.6"
  sha256 arm:   "21ad2a0e7821f6a79bbe83335cd351762d8ab1177825eb5d0ce6cd9283b99b58",
         intel: "cdcf146cf0814a0ec57d125fdac24456de054753e1c3cdfdf413a7fe5204cf49"

  on_arm do
    url "https://anoma.ly/release/crypt/files/21ad2a0e7821f6a79bbe83335cd351762d8ab1177825eb5d0ce6cd9283b99b58/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/cdcf146cf0814a0ec57d125fdac24456de054753e1c3cdfdf413a7fe5204cf49/Crypt-macos-#{arch}.dmg"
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
