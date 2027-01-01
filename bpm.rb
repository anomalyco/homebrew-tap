class Bpm < Formula
  desc "Process list you can sort, filter, move through and signal, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bpm/files/e0c0579cf6be8bcde29d0eb740a02d6e19fc58d276ee10581cf2588853f58aff/bpm-0.1.4-macos-arm64.tar.gz"
      sha256 "e0c0579cf6be8bcde29d0eb740a02d6e19fc58d276ee10581cf2588853f58aff"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bpm/files/e0c0579cf6be8bcde29d0eb740a02d6e19fc58d276ee10581cf2588853f58aff/bpm-0.1.4-macos-arm64.tar.gz"
      sha256 "e0c0579cf6be8bcde29d0eb740a02d6e19fc58d276ee10581cf2588853f58aff"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bpm/files/1eed0f75ae77ac40263f1bccf080285dc6341fa78d881e72d2b4c971e0b19811/bpm-0.1.4-linux-arm64.tar.gz"
      sha256 "1eed0f75ae77ac40263f1bccf080285dc6341fa78d881e72d2b4c971e0b19811"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bpm/files/d024c61b74e7e10ce871d162d6c7887ca30bbb605d807d860786eeb03002dd1f/bpm-0.1.4-linux-x64.tar.gz"
        sha256 "d024c61b74e7e10ce871d162d6c7887ca30bbb605d807d860786eeb03002dd1f"
      else
        url "https://anoma.ly/release/bpm/files/badb7b3c5bda74bd84ba840132df7fe98262c313c445ab18798182cba7f37f87/bpm-0.1.4-linux-x64-baseline.tar.gz"
        sha256 "badb7b3c5bda74bd84ba840132df7fe98262c313c445ab18798182cba7f37f87"
      end
    end
  end

  def install
    bin.install "bpm"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bpm --version")
  end
end
