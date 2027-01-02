class BloodTools < Formula
  desc "PATH shims that switch everyday Unix tools to Blood versions"
  homepage "https://blood-lang.org"
  version "0.3.0"
  license "MIT"

  depends_on "anomalyco/tap/bawk"
  depends_on "anomalyco/tap/bbat"
  depends_on "anomalyco/tap/bbench"
  depends_on "anomalyco/tap/bdiff"
  depends_on "anomalyco/tap/bdu"
  depends_on "anomalyco/tap/bfd"
  depends_on "anomalyco/tap/bgrep"
  depends_on "anomalyco/tap/bjq"
  depends_on "anomalyco/tap/blood-sd"
  depends_on "anomalyco/tap/bsed"
  depends_on "anomalyco/tap/bsort"
  depends_on "anomalyco/tap/bwc"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/blood-tools/files/1a4a436b82b130dbb230cb91ff6416dfc3d864c1857f486845133b71a99c3035/blood-tools-0.3.0-macos-arm64.tar.gz"
      sha256 "1a4a436b82b130dbb230cb91ff6416dfc3d864c1857f486845133b71a99c3035"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/blood-tools/files/1a4a436b82b130dbb230cb91ff6416dfc3d864c1857f486845133b71a99c3035/blood-tools-0.3.0-macos-arm64.tar.gz"
      sha256 "1a4a436b82b130dbb230cb91ff6416dfc3d864c1857f486845133b71a99c3035"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/blood-tools/files/f1d3e9574956decdcf2ae50086ae3d058d6763df4e776509a9cb3d5b84735f34/blood-tools-0.3.0-linux-arm64.tar.gz"
      sha256 "f1d3e9574956decdcf2ae50086ae3d058d6763df4e776509a9cb3d5b84735f34"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/blood-tools/files/a375f5b5017a12d12e3465c1d4dc61c5853cf322dcd2b58ca4302d9759563173/blood-tools-0.3.0-linux-x64.tar.gz"
        sha256 "a375f5b5017a12d12e3465c1d4dc61c5853cf322dcd2b58ca4302d9759563173"
      else
        url "https://anoma.ly/release/blood-tools/files/1594ae18a93a8dfa7a85f1c68cfea4b97658d6ac1fe381a708dd3e51bb02e4a6/blood-tools-0.3.0-linux-x64-baseline.tar.gz"
        sha256 "1594ae18a93a8dfa7a85f1c68cfea4b97658d6ac1fe381a708dd3e51bb02e4a6"
      end
    end
  end

  def install
    bin.install "blood-tools"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-tools --version")
  end
end
