# frozen_string_literal: true

cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.12"
  sha256 arm:   "825f394976e147e138eb0cdf3dc002d6610c2bdaf746b6e0d93bf67a34b37170",
         intel: "f698dd0adb089c755c76badd8d885b2aa66023b10818dd7cb3df825abf2e2349"

  on_arm do
    url "https://anoma.ly/release/crypt/files/825f394976e147e138eb0cdf3dc002d6610c2bdaf746b6e0d93bf67a34b37170/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/f698dd0adb089c755c76badd8d885b2aa66023b10818dd7cb3df825abf2e2349/Crypt-macos-#{arch}.dmg"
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
