cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.4"
  sha256 arm:   "8306e9fff1e19c9fa26f03e0716426a776cf35975bcce5b9ee50fb48eb1f90ef",
         intel: "3b97b5cef77751d926d45a5b0646efd8f8f5d57a0b7917ed39a230725fa3c18a"

  on_arm do
    url "https://anoma.ly/release/crypt/files/8306e9fff1e19c9fa26f03e0716426a776cf35975bcce5b9ee50fb48eb1f90ef/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/3b97b5cef77751d926d45a5b0646efd8f8f5d57a0b7917ed39a230725fa3c18a/Crypt-macos-#{arch}.dmg"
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
