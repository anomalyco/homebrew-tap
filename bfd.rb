class Bfd < Formula
  desc "Drop-in parallel fd file finder written in safe Blood"
  homepage "https://blood-lang.org/bfd"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bfd/files/10754df0007f3f1609191ef31db2c56108fd3c58fba75f3da16f2a43a77802ea/bfd-0.1.3-macos-arm64.tar.gz"
      sha256 "10754df0007f3f1609191ef31db2c56108fd3c58fba75f3da16f2a43a77802ea"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bfd/files/f8a55b24b739a086f0258277b21fa8ef70fd5b645bc2f13a261f1fa3b3da935c/bfd-0.1.3-linux-arm64.tar.gz"
      sha256 "f8a55b24b739a086f0258277b21fa8ef70fd5b645bc2f13a261f1fa3b3da935c"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bfd/files/fe58e2f8e1ce8c124041fcec072104b2929b0fcb170c3b3c24e554c7c0d4b8da/bfd-0.1.3-linux-x64.tar.gz"
        sha256 "fe58e2f8e1ce8c124041fcec072104b2929b0fcb170c3b3c24e554c7c0d4b8da"
      else
        url "https://anoma.ly/release/bfd/files/4c1db8ffd17543889d70595ca51a3fa8edb5038327845c28458b9c5c3a826871/bfd-0.1.3-linux-x64-baseline.tar.gz"
        sha256 "4c1db8ffd17543889d70595ca51a3fa8edb5038327845c28458b9c5c3a826871"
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
