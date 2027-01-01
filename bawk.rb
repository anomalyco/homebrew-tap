class Bawk < Formula
  desc "Awk interpreter, written in Blood"
  homepage "https://blood-lang.org/bawk"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bawk/files/d02a412d2e4ab5dade6fa2a35244f452ccb4bd457821b48f4cbf9dfa8af1bafb/bawk-0.2.0-macos-arm64.tar.gz"
      sha256 "d02a412d2e4ab5dade6fa2a35244f452ccb4bd457821b48f4cbf9dfa8af1bafb"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bawk/files/d02a412d2e4ab5dade6fa2a35244f452ccb4bd457821b48f4cbf9dfa8af1bafb/bawk-0.2.0-macos-arm64.tar.gz"
      sha256 "d02a412d2e4ab5dade6fa2a35244f452ccb4bd457821b48f4cbf9dfa8af1bafb"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bawk/files/17b84c396d558678a93fb6530f3c2c36af961973917dd29a9267b147007fb714/bawk-0.2.0-linux-arm64.tar.gz"
      sha256 "17b84c396d558678a93fb6530f3c2c36af961973917dd29a9267b147007fb714"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bawk/files/55768ff9d5d4cc376e48464ea220cecbe9779fd498882d4cc6124b1099cdb8fd/bawk-0.2.0-linux-x64.tar.gz"
        sha256 "55768ff9d5d4cc376e48464ea220cecbe9779fd498882d4cc6124b1099cdb8fd"
      else
        url "https://anoma.ly/release/bawk/files/33fa1511df439dbde200cfcdb2ebb811fd362862dd00234c6f094c888d90c859/bawk-0.2.0-linux-x64-baseline.tar.gz"
        sha256 "33fa1511df439dbde200cfcdb2ebb811fd362862dd00234c6f094c888d90c859"
      end
    end
  end

  def install
    bin.install "bawk"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bawk --version")
  end
end
