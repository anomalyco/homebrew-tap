class Blood < Formula
  desc "Self-hosting systems language written in Blood"
  homepage "https://blood-lang.org"
  version "0.0.30"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.30/blood-0.0.30-macos-arm64.tar.gz"
      sha256 "302e8fa1c7cdf15822870f8c4577eb7fd1f4796f06beedba6f545f2ac55007ed"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.30/blood-0.0.30-macos-arm64.tar.gz"
      sha256 "302e8fa1c7cdf15822870f8c4577eb7fd1f4796f06beedba6f545f2ac55007ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.30/blood-0.0.30-linux-arm64.tar.gz"
      sha256 "db755c912a1de54152ba1cb7bebcc0cf7266356416df4f29e650df3bae96a387"
    end
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.30/blood-0.0.30-linux-x86_64.tar.gz"
      sha256 "634709a5df3dcea0b6922ad6d48c426cfe92987f1457c4a13e678ab4915cf1ab"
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
