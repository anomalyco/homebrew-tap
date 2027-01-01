cask "crypt" do
  arch arm: "arm64", intel: "x64"

  version "0.3.8"
  sha256 arm:   "aeb4d738c2eeee4a70499107cea29036abe9d55e27638d0b8bd596006a69402b",
         intel: "bea53a9afd041647edc5e15abf9442a954e4a08749962b1d4f8fbecac2abb407"

  on_arm do
    url "https://anoma.ly/release/crypt/files/aeb4d738c2eeee4a70499107cea29036abe9d55e27638d0b8bd596006a69402b/Crypt-macos-#{arch}.dmg"
  end
  on_intel do
    url "https://anoma.ly/release/crypt/files/bea53a9afd041647edc5e15abf9442a954e4a08749962b1d4f8fbecac2abb407/Crypt-macos-#{arch}.dmg"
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
