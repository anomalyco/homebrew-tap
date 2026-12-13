class Bdiff < Formula
  desc "Drop-in diff that writes and applies unified patches, in safe Blood"
  homepage "https://blood-lang.org/bdiff"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bdiff/files/2d3f4735872d8f56bee154ff655035031ec721bb4a111a56e46f74d45c7d591c/bdiff-0.2.0-macos-arm64.tar.gz"
      sha256 "2d3f4735872d8f56bee154ff655035031ec721bb4a111a56e46f74d45c7d591c"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdiff/files/9cba321107c426c015de95f9b82049b3c1984aae74c1ebd43f9f3f90985188a6/bdiff-0.2.0-linux-arm64.tar.gz"
      sha256 "9cba321107c426c015de95f9b82049b3c1984aae74c1ebd43f9f3f90985188a6"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdiff/files/e8f5bf2003c47497e8189c09ef1bcfeef7849e95769d0a87391379d21a35801f/bdiff-0.2.0-linux-x64.tar.gz"
        sha256 "e8f5bf2003c47497e8189c09ef1bcfeef7849e95769d0a87391379d21a35801f"
      else
        url "https://anoma.ly/release/bdiff/files/98d833b094bb1c62f885f78194411497a52322fe37584823ce704bd207edff35/bdiff-0.2.0-linux-x64-baseline.tar.gz"
        sha256 "98d833b094bb1c62f885f78194411497a52322fe37584823ce704bd207edff35"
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
