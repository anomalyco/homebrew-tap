class Bdiff < Formula
  desc "File comparison tool that writes and applies unified patches, written in Blood"
  homepage "https://blood-lang.org"
  version "0.2.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bdiff/files/752230e9a8eff24030ac51896cf5bf67937a7f36ec1dbd20e72a1cfba2c91ecd/bdiff-0.2.4-macos-arm64.tar.gz"
      sha256 "752230e9a8eff24030ac51896cf5bf67937a7f36ec1dbd20e72a1cfba2c91ecd"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bdiff/files/752230e9a8eff24030ac51896cf5bf67937a7f36ec1dbd20e72a1cfba2c91ecd/bdiff-0.2.4-macos-arm64.tar.gz"
      sha256 "752230e9a8eff24030ac51896cf5bf67937a7f36ec1dbd20e72a1cfba2c91ecd"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdiff/files/1bc97f25d0702f9d9ae86d597367c83d4f1db11867c740d01856ccce9abd6e5e/bdiff-0.2.4-linux-arm64.tar.gz"
      sha256 "1bc97f25d0702f9d9ae86d597367c83d4f1db11867c740d01856ccce9abd6e5e"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdiff/files/3ff934a0b47b0dbdfcf104d7ffa6e2472489152f39ae23b7139d108ddb79675c/bdiff-0.2.4-linux-x64.tar.gz"
        sha256 "3ff934a0b47b0dbdfcf104d7ffa6e2472489152f39ae23b7139d108ddb79675c"
      else
        url "https://anoma.ly/release/bdiff/files/26d9bd7286a04fa7eb3ec1f2c4458e33f50bf6a577f42514fc86b2c8ab9fae82/bdiff-0.2.4-linux-x64-baseline.tar.gz"
        sha256 "26d9bd7286a04fa7eb3ec1f2c4458e33f50bf6a577f42514fc86b2c8ab9fae82"
      end
    end
  end

  def install
    bin.install "bdiff"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bdiff --version")
  end
end
