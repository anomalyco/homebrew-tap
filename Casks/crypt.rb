# frozen_string_literal: true

cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.10"
  sha256 arm:   "5343a734bb502b9c24bd596c51b8246050ffd157f680d7dcf36a30ab9e5f9a56",
         intel: "4b25c5b2685c799e7808c50c5bccdbb084fa134a2b5360258bbce64d949dca6d"

  on_arm do
    url "https://anoma.ly/release/crypt/files/5343a734bb502b9c24bd596c51b8246050ffd157f680d7dcf36a30ab9e5f9a56/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/4b25c5b2685c799e7808c50c5bccdbb084fa134a2b5360258bbce64d949dca6d/Crypt-macos-#{arch}.dmg"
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
