class Blood < Formula
  desc "Self-hosting systems language written in Blood"
  homepage "https://blood-lang.org"
  version "0.0.28"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.28/blood-0.0.28-macos-arm64.tar.gz"
      sha256 "67037f4b13d6e8eacfd9f320dac2a02f9f6fe393263bed06d02ba281db2d9ee1"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.28/blood-0.0.28-macos-arm64.tar.gz"
      sha256 "67037f4b13d6e8eacfd9f320dac2a02f9f6fe393263bed06d02ba281db2d9ee1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.28/blood-0.0.28-linux-arm64.tar.gz"
      sha256 "657610f36a2c0b04148a651f2f1308f58ef304e11f2991a4b7e0ad2207db1bce"
    end
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.28/blood-0.0.28-linux-x86_64.tar.gz"
      sha256 "6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b"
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
