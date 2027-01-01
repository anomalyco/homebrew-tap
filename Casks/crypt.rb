cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.9"
  sha256 arm:   "da87a19e90d48307ae8f8cf311540de1569160f6ab2743395342bf3b36ee6199",
         intel: "0b8aeb5db0d80c8b0b13156d3831e2d54a6b5309e89cc72d45bdffd64c62e63b"

  on_arm do
    url "https://anoma.ly/release/crypt/files/da87a19e90d48307ae8f8cf311540de1569160f6ab2743395342bf3b36ee6199/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/0b8aeb5db0d80c8b0b13156d3831e2d54a6b5309e89cc72d45bdffd64c62e63b/Crypt-macos-#{arch}.dmg"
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
