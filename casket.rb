class Casket < Formula
  desc "Native build isolation for cooperative build processes"
  homepage "https://anoma.ly/release/casket/cli/stable.json"
  version "0.1.0"

  on_macos do
    depends_on arch: :arm64
    url "https://anoma.ly/release/casket/files/2cfd08071230621bafa378ed1acb76ba3ab447e278b018d27a03c17b3376507a/casket-0.1.0-macos-arm64.tar.gz"
    sha256 "2cfd08071230621bafa378ed1acb76ba3ab447e278b018d27a03c17b3376507a"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://anoma.ly/release/casket/files/e516ec7fc9d4675de8ebc45266118bdedaaf3a9a6165f8f57dcf52bb4039727b/casket-0.1.0-linux-x64.tar.gz"
    sha256 "e516ec7fc9d4675de8ebc45266118bdedaaf3a9a6165f8f57dcf52bb4039727b"
  end

  def install
    bin.install "casket"
  end

  test do
    assert_equal "casket #{version}", shell_output("#{bin}/casket --version").strip
  end
end
