class Bfd < Formula
  desc "Drop-in parallel fd file finder written in safe Blood"
  homepage "https://blood-lang.org/bfd"
  version "0.1.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bfd/files/f9a70153ac93bd2ad71ae68bff830117fbd78c62e0a64cb697902459f2bd5ac7/bfd-0.1.5-macos-arm64.tar.gz"
      sha256 "f9a70153ac93bd2ad71ae68bff830117fbd78c62e0a64cb697902459f2bd5ac7"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bfd/files/f9a70153ac93bd2ad71ae68bff830117fbd78c62e0a64cb697902459f2bd5ac7/bfd-0.1.5-macos-arm64.tar.gz"
      sha256 "f9a70153ac93bd2ad71ae68bff830117fbd78c62e0a64cb697902459f2bd5ac7"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bfd/files/99146f3c0df48f9dab98eb3eb916d80a097b4d121a2afd2196fccd64c022040d/bfd-0.1.5-linux-arm64.tar.gz"
      sha256 "99146f3c0df48f9dab98eb3eb916d80a097b4d121a2afd2196fccd64c022040d"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bfd/files/24678737810d733349fb859d10bc9365d0c903a0b89f4a674df3fc1b7a86306d/bfd-0.1.5-linux-x64.tar.gz"
        sha256 "24678737810d733349fb859d10bc9365d0c903a0b89f4a674df3fc1b7a86306d"
      else
        url "https://anoma.ly/release/bfd/files/f53ac8f69e20baee2298f77331cf1f13ba5caaffb278b3732c4d122155bfc7bb/bfd-0.1.5-linux-x64-baseline.tar.gz"
        sha256 "f53ac8f69e20baee2298f77331cf1f13ba5caaffb278b3732c4d122155bfc7bb"
      end
    end
  end

  def install
    bin.install "bfd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfd --version")
  end
end
