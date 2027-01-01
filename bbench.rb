class Bbench < Formula
  desc "CLI and systems benchmarking tool with output parity gates, in Blood"
  homepage "https://blood-lang.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bbench/files/975a07c02fa17e91e1429cb2594d80ae45b07d546c0a235c418fe9eada73948b/bbench-0.1.0-macos-arm64.tar.gz"
      sha256 "975a07c02fa17e91e1429cb2594d80ae45b07d546c0a235c418fe9eada73948b"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bbench/files/975a07c02fa17e91e1429cb2594d80ae45b07d546c0a235c418fe9eada73948b/bbench-0.1.0-macos-arm64.tar.gz"
      sha256 "975a07c02fa17e91e1429cb2594d80ae45b07d546c0a235c418fe9eada73948b"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bbench/files/147b76d23cc734e6c49504a693e49de92da6840d427cbd7ea3a988c184755fc2/bbench-0.1.0-linux-arm64.tar.gz"
      sha256 "147b76d23cc734e6c49504a693e49de92da6840d427cbd7ea3a988c184755fc2"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bbench/files/9eefde73c0514ca774241f7934a8363bc79625dfabcfcc22e614e89db5ab8f7b/bbench-0.1.0-linux-x64.tar.gz"
        sha256 "9eefde73c0514ca774241f7934a8363bc79625dfabcfcc22e614e89db5ab8f7b"
      else
        url "https://anoma.ly/release/bbench/files/1b6c6367ff5c2e842ad3930cab80486328fe54b40d0815dc7a86d6547086c95b/bbench-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "1b6c6367ff5c2e842ad3930cab80486328fe54b40d0815dc7a86d6547086c95b"
      end
    end
  end

  def install
    bin.install "bbench"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bbench --version")
  end
end
