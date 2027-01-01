class Bjq < Formula
  desc "JSON query tool, written in Blood"
  homepage "https://blood-lang.org/bjq"
  version "0.1.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bjq/files/8120a633307457102322a87215815844ac6736c58e367a4726dba7664df2b084/bjq-0.1.3-macos-arm64.tar.gz"
      sha256 "8120a633307457102322a87215815844ac6736c58e367a4726dba7664df2b084"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bjq/files/8120a633307457102322a87215815844ac6736c58e367a4726dba7664df2b084/bjq-0.1.3-macos-arm64.tar.gz"
      sha256 "8120a633307457102322a87215815844ac6736c58e367a4726dba7664df2b084"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bjq/files/0db822ab3f9343d5df3483c7886f085d900f8fbb9c1e9225f6e7c881c86af5f2/bjq-0.1.3-linux-arm64.tar.gz"
      sha256 "0db822ab3f9343d5df3483c7886f085d900f8fbb9c1e9225f6e7c881c86af5f2"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bjq/files/d8bc76d277973e0d9cf15b3c65f3771820480a6422407b29c4d8afb5404dac4c/bjq-0.1.3-linux-x64.tar.gz"
        sha256 "d8bc76d277973e0d9cf15b3c65f3771820480a6422407b29c4d8afb5404dac4c"
      else
        url "https://anoma.ly/release/bjq/files/46d40b51ff72ffb68e0f575eaa76af953c8a58274384982fa1b61150f64c3101/bjq-0.1.3-linux-x64-baseline.tar.gz"
        sha256 "46d40b51ff72ffb68e0f575eaa76af953c8a58274384982fa1b61150f64c3101"
      end
    end
  end

  def install
    bin.install "bjq"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bjq --version")
  end
end
