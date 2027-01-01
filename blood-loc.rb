class BloodLoc < Formula
  desc "Fast parallel code line counter, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/blood-loc/files/5796dd22b5e297f4ef3e704e8d829d98b2a582ed8c5792ea1e51966301fd7bdd/blood-loc-0.1.0-macos-arm64.tar.gz"
      sha256 "5796dd22b5e297f4ef3e704e8d829d98b2a582ed8c5792ea1e51966301fd7bdd"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/blood-loc/files/5796dd22b5e297f4ef3e704e8d829d98b2a582ed8c5792ea1e51966301fd7bdd/blood-loc-0.1.0-macos-arm64.tar.gz"
      sha256 "5796dd22b5e297f4ef3e704e8d829d98b2a582ed8c5792ea1e51966301fd7bdd"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/blood-loc/files/924ac1dfd5cb9f3c9d4f4773688d8edeb90b99ef896ebbae77438765ede87147/blood-loc-0.1.0-linux-arm64.tar.gz"
      sha256 "924ac1dfd5cb9f3c9d4f4773688d8edeb90b99ef896ebbae77438765ede87147"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/blood-loc/files/8cba4336091380178847c38fc34e449358b58afb2188db94c5d8d76df2555639/blood-loc-0.1.0-linux-x64.tar.gz"
        sha256 "8cba4336091380178847c38fc34e449358b58afb2188db94c5d8d76df2555639"
      else
        url "https://anoma.ly/release/blood-loc/files/81deef3fecc5b0fc7b1be2b17671e3f8b966546c2571bec058fab9747e9fbe2f/blood-loc-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "81deef3fecc5b0fc7b1be2b17671e3f8b966546c2571bec058fab9747e9fbe2f"
      end
    end
  end

  def install
    bin.install "blood-loc"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-loc --version")
  end
end
