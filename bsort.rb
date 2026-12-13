class Bsort < Formula
  desc "Drop-in POSIX and GNU sort written in safe Blood"
  homepage "https://blood-lang.org/bsort"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bsort/files/cecbe80a6a6ba033d683315d9ecf41119709dda171aa363e9b9ca24d4562acea/bsort-0.1.0-macos-arm64.tar.gz"
      sha256 "cecbe80a6a6ba033d683315d9ecf41119709dda171aa363e9b9ca24d4562acea"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bsort/files/607bc577ac202cb5ffc9a85c107afee7d2ebb3b9e8a2564514c2c08a68fe9ed7/bsort-0.1.0-linux-arm64.tar.gz"
      sha256 "607bc577ac202cb5ffc9a85c107afee7d2ebb3b9e8a2564514c2c08a68fe9ed7"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bsort/files/24d4afb4af8a5e57cfdcf3bfdca55b3e9234119020f7ecf5768acbc1bd44b37b/bsort-0.1.0-linux-x64.tar.gz"
        sha256 "24d4afb4af8a5e57cfdcf3bfdca55b3e9234119020f7ecf5768acbc1bd44b37b"
      else
        url "https://anoma.ly/release/bsort/files/706bca3726cce1b29f6250c38d09aa23c4e67e6b43f7efa78861c2b386083476/bsort-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "706bca3726cce1b29f6250c38d09aa23c4e67e6b43f7efa78861c2b386083476"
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
