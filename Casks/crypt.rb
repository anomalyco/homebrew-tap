cask "crypt" do
  version "0.3.3"
  sha256 "86b9d3e39be240a48ef0c6cb39acc1c0d73c8b5ff537a5a952b4f146d885fe35"

  url "https://anoma.ly/release/crypt/files/86b9d3e39be240a48ef0c6cb39acc1c0d73c8b5ff537a5a952b4f146d885fe35/Crypt-macos-arm64.dmg"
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
  depends_on arch: :arm64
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
