class Bwc < Formula
  desc "Streaming line, word, byte, and character counter, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bwc/files/e49fcf2d6c348908efba7b84ef0973848a84bb0823fcff2457fabdf35edd0d8e/bwc-0.1.0-macos-arm64.tar.gz"
      sha256 "e49fcf2d6c348908efba7b84ef0973848a84bb0823fcff2457fabdf35edd0d8e"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bwc/files/e49fcf2d6c348908efba7b84ef0973848a84bb0823fcff2457fabdf35edd0d8e/bwc-0.1.0-macos-arm64.tar.gz"
      sha256 "e49fcf2d6c348908efba7b84ef0973848a84bb0823fcff2457fabdf35edd0d8e"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bwc/files/372d45c30588329d66a93c58c1dc697251a4ff277ebebbb73a0391ea73e4c5ab/bwc-0.1.0-linux-arm64.tar.gz"
      sha256 "372d45c30588329d66a93c58c1dc697251a4ff277ebebbb73a0391ea73e4c5ab"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bwc/files/f85510136dc1498713808ae8ddc8da59928d5ce3e24a2c794e1c4d3d169cb389/bwc-0.1.0-linux-x64.tar.gz"
        sha256 "f85510136dc1498713808ae8ddc8da59928d5ce3e24a2c794e1c4d3d169cb389"
      else
        url "https://anoma.ly/release/bwc/files/b5a7e301dda310afa32bf07ce8f39401151adfb10beb596538207c45639cc6ba/bwc-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "b5a7e301dda310afa32bf07ce8f39401151adfb10beb596538207c45639cc6ba"
      end
    end
  end

  def install
    bin.install "bwc"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bwc --version")
  end
end
