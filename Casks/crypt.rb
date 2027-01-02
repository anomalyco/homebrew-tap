# frozen_string_literal: true

cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.11"
  sha256 arm:   "c30984f476456b287aebaf8666a0c15d67a24ce7591a03c0d073c0dac7f9e2c8",
         intel: "fec4c50ccb12a14d77f110a5311e0d7da67071c37fe34df0fa95c7ab0640231a"

  on_arm do
    url "https://anoma.ly/release/crypt/files/c30984f476456b287aebaf8666a0c15d67a24ce7591a03c0d073c0dac7f9e2c8/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/fec4c50ccb12a14d77f110a5311e0d7da67071c37fe34df0fa95c7ab0640231a/Crypt-macos-#{arch}.dmg"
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
