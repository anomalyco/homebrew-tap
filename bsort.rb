class Bsort < Formula
  desc "Drop-in POSIX and GNU sort written in safe Blood"
  homepage "https://blood-lang.org/bsort"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bsort/files/343b6bb80e934d52dfada6a9e76ae2011f9227ddf95aa53beca23ae11adddc02/bsort-0.1.1-macos-arm64.tar.gz"
      sha256 "343b6bb80e934d52dfada6a9e76ae2011f9227ddf95aa53beca23ae11adddc02"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bsort/files/343b6bb80e934d52dfada6a9e76ae2011f9227ddf95aa53beca23ae11adddc02/bsort-0.1.1-macos-arm64.tar.gz"
      sha256 "343b6bb80e934d52dfada6a9e76ae2011f9227ddf95aa53beca23ae11adddc02"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bsort/files/58115fb672b7bfb74d6e9d9cf65f9708334b154669107de9a8645f3f6992ad6e/bsort-0.1.1-linux-arm64.tar.gz"
      sha256 "58115fb672b7bfb74d6e9d9cf65f9708334b154669107de9a8645f3f6992ad6e"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bsort/files/a7ebaa8d7158f4424a433a32fb476e6655ec387166b2e219910bdbd9e125b66a/bsort-0.1.1-linux-x64.tar.gz"
        sha256 "a7ebaa8d7158f4424a433a32fb476e6655ec387166b2e219910bdbd9e125b66a"
      else
        url "https://anoma.ly/release/bsort/files/a180e03b5e528ca3e602b06e2888aee75a231f3144dee4a0ba9c67f97fb912ee/bsort-0.1.1-linux-x64-baseline.tar.gz"
        sha256 "a180e03b5e528ca3e602b06e2888aee75a231f3144dee4a0ba9c67f97fb912ee"
      end
    end
  end

  def install
    bin.install "bsort"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bsort --version")
  end
end
