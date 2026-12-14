class Bdiff < Formula
  desc "Drop-in diff that writes and applies unified patches, in safe Blood"
  homepage "https://blood-lang.org/bdiff"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bdiff/files/48f14ea539796a785ac922cbc920b05d3b032d850b9e751a1a7dc35e9d066611/bdiff-0.2.2-macos-arm64.tar.gz"
      sha256 "48f14ea539796a785ac922cbc920b05d3b032d850b9e751a1a7dc35e9d066611"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdiff/files/2b9e5dc46653bd660e4d96f2da485e1c5947f9b0bddb1790e6939a2c491b327d/bdiff-0.2.2-linux-arm64.tar.gz"
      sha256 "2b9e5dc46653bd660e4d96f2da485e1c5947f9b0bddb1790e6939a2c491b327d"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdiff/files/11018f228c5aabdacaaaed2c62cf645dfec64a7e2af25dada5fc2024cfad95f3/bdiff-0.2.2-linux-x64.tar.gz"
        sha256 "11018f228c5aabdacaaaed2c62cf645dfec64a7e2af25dada5fc2024cfad95f3"
      else
        url "https://anoma.ly/release/bdiff/files/68c2ec8e8dd593e749b5639cdf010853b60a3c11fc1380a20a5df7c6bc879da4/bdiff-0.2.2-linux-x64-baseline.tar.gz"
        sha256 "68c2ec8e8dd593e749b5639cdf010853b60a3c11fc1380a20a5df7c6bc879da4"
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
