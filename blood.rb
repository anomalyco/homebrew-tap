class Blood < Formula
  desc "Self-hosting systems language written in Blood"
  homepage "https://blood-lang.org"
  version "0.0.29"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.29/blood-0.0.29-macos-arm64.tar.gz"
      sha256 "f9d08c66232ecf20ac9b57653e9556fd1f21e956e72cae2ba7cf829e303e7e86"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.29/blood-0.0.29-macos-arm64.tar.gz"
      sha256 "f9d08c66232ecf20ac9b57653e9556fd1f21e956e72cae2ba7cf829e303e7e86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.29/blood-0.0.29-linux-arm64.tar.gz"
      sha256 "7d89c373b932ae318c022644e7101fa9a2cd792ff293e76012c19abcc5b51025"
    end
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.29/blood-0.0.29-linux-x86_64.tar.gz"
      sha256 "9b79537d6096747979ea1d63d92a14aacd4a041ab8e1b4c6e8e74329ab421083"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"blood"
    bin.install_symlink libexec/"blood-dev"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood --version")
  end
end
