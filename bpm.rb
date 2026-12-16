class Bpm < Formula
  desc "Process list you can sort, filter, move through and signal, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bpm/files/3a9383444e01ffa1a2a6a014c8121d3191c236f4e696e2044284a90bf814b248/bpm-0.1.3-macos-arm64.tar.gz"
      sha256 "3a9383444e01ffa1a2a6a014c8121d3191c236f4e696e2044284a90bf814b248"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bpm/files/3a9383444e01ffa1a2a6a014c8121d3191c236f4e696e2044284a90bf814b248/bpm-0.1.3-macos-arm64.tar.gz"
      sha256 "3a9383444e01ffa1a2a6a014c8121d3191c236f4e696e2044284a90bf814b248"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bpm/files/b153a4eb9371287263a4c8d56fd69fc1db444c1b2afdb6a6900d0ef8108c53d8/bpm-0.1.3-linux-arm64.tar.gz"
      sha256 "b153a4eb9371287263a4c8d56fd69fc1db444c1b2afdb6a6900d0ef8108c53d8"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bpm/files/454b1e1f9c23f0010a2c45c746ab4bc1435a67b75b00b970d136d6163e161814/bpm-0.1.3-linux-x64.tar.gz"
        sha256 "454b1e1f9c23f0010a2c45c746ab4bc1435a67b75b00b970d136d6163e161814"
      else
        url "https://anoma.ly/release/bpm/files/0934eaac3165b9eac36d7f78bfae26adb59c5ad3b613f762bdd8db3ce1aaecee/bpm-0.1.3-linux-x64-baseline.tar.gz"
        sha256 "0934eaac3165b9eac36d7f78bfae26adb59c5ad3b613f762bdd8db3ce1aaecee"
      end
    end
  end

  def install
    bin.install "bpm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bpm --version")
  end
end
