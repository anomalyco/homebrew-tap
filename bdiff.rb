class Bdiff < Formula
  desc "Drop-in diff that writes and applies unified patches, in safe Blood"
  homepage "https://blood-lang.org/bdiff"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bdiff/files/f7b143ee60ed315595ff93b1f7edd4e7a210445f8f562720c7597c5d037dfa7f/bdiff-0.2.1-macos-arm64.tar.gz"
      sha256 "f7b143ee60ed315595ff93b1f7edd4e7a210445f8f562720c7597c5d037dfa7f"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdiff/files/0f82d9c986bb320aaf5fa9804b960969626a0e26e63957a2b3e39dcb51abd0d2/bdiff-0.2.1-linux-arm64.tar.gz"
      sha256 "0f82d9c986bb320aaf5fa9804b960969626a0e26e63957a2b3e39dcb51abd0d2"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdiff/files/fb37ff77964c0dd04303f98e2ad94bc390637408065dd28a580e2178a1ba2b7e/bdiff-0.2.1-linux-x64.tar.gz"
        sha256 "fb37ff77964c0dd04303f98e2ad94bc390637408065dd28a580e2178a1ba2b7e"
      else
        url "https://anoma.ly/release/bdiff/files/ac917546d88a8a05d84e72547a35b58ca2c4e5f31ccd71341152534d19b77e48/bdiff-0.2.1-linux-x64-baseline.tar.gz"
        sha256 "ac917546d88a8a05d84e72547a35b58ca2c4e5f31ccd71341152534d19b77e48"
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
