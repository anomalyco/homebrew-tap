class Blood < Formula
  desc "Self-hosting systems language written in Blood"
  homepage "https://blood-lang.org"
  version "0.0.27"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.27/blood-0.0.27-macos-arm64.tar.gz"
      sha256 "cc95dee3f8a31e936fe7514a99278d6b0498cbb72079a117b37cb08515e1ce2a"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.27/blood-0.0.27-macos-arm64.tar.gz"
      sha256 "cc95dee3f8a31e936fe7514a99278d6b0498cbb72079a117b37cb08515e1ce2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.27/blood-0.0.27-linux-arm64.tar.gz"
      sha256 "ad4bcbe4fe12e65ca046b0d20f3ee0da6071c7149c9a466cf1626da9133971a8"
    end
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.27/blood-0.0.27-linux-x86_64.tar.gz"
      sha256 "cf8ed8424b7a6bf28425c3464ba9f4d4c005bd0a3c424a14df612ece0e28878a"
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
