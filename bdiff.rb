class Bdiff < Formula
  desc "Drop-in diff that writes and applies unified patches, in safe Blood"
  homepage "https://blood-lang.org/bdiff"
  version "0.2.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bdiff/files/7c450f7bcfaa6114b34a739760f8db919687e616243263a175ca1d3cadf923ee/bdiff-0.2.3-macos-arm64.tar.gz"
      sha256 "7c450f7bcfaa6114b34a739760f8db919687e616243263a175ca1d3cadf923ee"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bdiff/files/7c450f7bcfaa6114b34a739760f8db919687e616243263a175ca1d3cadf923ee/bdiff-0.2.3-macos-arm64.tar.gz"
      sha256 "7c450f7bcfaa6114b34a739760f8db919687e616243263a175ca1d3cadf923ee"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdiff/files/c72429f13d7826539f5b428597c18eb4ad0193f5a4bc6e49175d41eb0e2aba53/bdiff-0.2.3-linux-arm64.tar.gz"
      sha256 "c72429f13d7826539f5b428597c18eb4ad0193f5a4bc6e49175d41eb0e2aba53"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdiff/files/92367abea7a68dbb9edf1ae4f6e6d8b837afddb7a297a1764a532da2a3359eb4/bdiff-0.2.3-linux-x64.tar.gz"
        sha256 "92367abea7a68dbb9edf1ae4f6e6d8b837afddb7a297a1764a532da2a3359eb4"
      else
        url "https://anoma.ly/release/bdiff/files/6b31becdeb24bfbe01e07db2b17e50bd51c1e8a1a8bbcfad7e912bf2e41e80fe/bdiff-0.2.3-linux-x64-baseline.tar.gz"
        sha256 "6b31becdeb24bfbe01e07db2b17e50bd51c1e8a1a8bbcfad7e912bf2e41e80fe"
      end
    end
  end

  def install
    bin.install "bdiff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bdiff --version")
  end
end
