class Bfzf < Formula
  desc "Non-interactive stdin-to-stdout fuzzy line filter, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bfzf/files/c26ace64bdeb0036fe66259cea27d04eb061c9937f8fa3aaf2e1c176478bd74a/bfzf-0.1.0-macos-arm64.tar.gz"
      sha256 "c26ace64bdeb0036fe66259cea27d04eb061c9937f8fa3aaf2e1c176478bd74a"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bfzf/files/c26ace64bdeb0036fe66259cea27d04eb061c9937f8fa3aaf2e1c176478bd74a/bfzf-0.1.0-macos-arm64.tar.gz"
      sha256 "c26ace64bdeb0036fe66259cea27d04eb061c9937f8fa3aaf2e1c176478bd74a"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bfzf/files/dbdf36995f04a0e99baf33644876a9915a3a4768ac8466447615505b2b592141/bfzf-0.1.0-linux-arm64.tar.gz"
      sha256 "dbdf36995f04a0e99baf33644876a9915a3a4768ac8466447615505b2b592141"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bfzf/files/8be76ee8a770ea572abcef4ea39451ef43be938d8e68ce15a2d690ef09ed0119/bfzf-0.1.0-linux-x64.tar.gz"
        sha256 "8be76ee8a770ea572abcef4ea39451ef43be938d8e68ce15a2d690ef09ed0119"
      else
        url "https://anoma.ly/release/bfzf/files/2379bfde88e86cf4870a21a3fc20ddc8019cb24b17d67cc044bcbbb58f513e71/bfzf-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "2379bfde88e86cf4870a21a3fc20ddc8019cb24b17d67cc044bcbbb58f513e71"
      end
    end
  end

  def install
    bin.install "bfzf"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfzf --version")
  end
end
