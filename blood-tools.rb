class BloodTools < Formula
  desc "Switch everyday Unix tools to their Blood drop-ins with PATH shims"
  homepage "https://blood-lang.org"
  version "0.2.0"
  license "MIT"

  depends_on "anomalyco/tap/bawk"
  depends_on "anomalyco/tap/bdu"
  depends_on "anomalyco/tap/bfd"
  depends_on "anomalyco/tap/bgrep"
  depends_on "anomalyco/tap/bjq"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/blood-tools/files/93a0e47f5a8489a3f4e7cbb9e52a67238da72b4dd6e4fcf6e3a469ed09f3726d/blood-tools-0.2.0-macos-arm64.tar.gz"
      sha256 "93a0e47f5a8489a3f4e7cbb9e52a67238da72b4dd6e4fcf6e3a469ed09f3726d"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/blood-tools/files/439448fad20df1fcfd414c51735f48526e680f4e7554bdeeaf4c5c0deb5588c2/blood-tools-0.2.0-linux-arm64.tar.gz"
      sha256 "439448fad20df1fcfd414c51735f48526e680f4e7554bdeeaf4c5c0deb5588c2"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/blood-tools/files/984819704d2de770fdf73f8845c14b9e85fe9b4b50788b035fc7e2ff286c2720/blood-tools-0.2.0-linux-x64.tar.gz"
        sha256 "984819704d2de770fdf73f8845c14b9e85fe9b4b50788b035fc7e2ff286c2720"
      else
        url "https://anoma.ly/release/blood-tools/files/2ce3e890047957837c15ca7cd965a65f330fddacb7becd8f51519fa0f39046a7/blood-tools-0.2.0-linux-x64-baseline.tar.gz"
        sha256 "2ce3e890047957837c15ca7cd965a65f330fddacb7becd8f51519fa0f39046a7"
      end
    end
  end

  def install
    bin.install "blood-tools"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-tools --version")
  end
end
