# frozen_string_literal: true

cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.13"
  sha256 arm:   "936e2e5b7306abfbcc756ff415440531a3a2f3aa5052f68c6352228948672fd0",
         intel: "0a277e5a29d12c2b90d84cf88cea597ce80f08e08fb44177d517ee9b502f5f7e"

  on_arm do
    url "https://anoma.ly/release/crypt/files/936e2e5b7306abfbcc756ff415440531a3a2f3aa5052f68c6352228948672fd0/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/0a277e5a29d12c2b90d84cf88cea597ce80f08e08fb44177d517ee9b502f5f7e/Crypt-macos-#{arch}.dmg"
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
