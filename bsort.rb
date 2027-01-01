class Bsort < Formula
  desc "Numeric and text line sorting tool, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bsort/files/1b9d559635fdd11547d8cdd24a8bd80f575551ebe4a2a1e2b4e1c5a4aadd0841/bsort-0.1.2-macos-arm64.tar.gz"
      sha256 "1b9d559635fdd11547d8cdd24a8bd80f575551ebe4a2a1e2b4e1c5a4aadd0841"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bsort/files/1b9d559635fdd11547d8cdd24a8bd80f575551ebe4a2a1e2b4e1c5a4aadd0841/bsort-0.1.2-macos-arm64.tar.gz"
      sha256 "1b9d559635fdd11547d8cdd24a8bd80f575551ebe4a2a1e2b4e1c5a4aadd0841"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bsort/files/d15f9a3c49a09a959a9508b1520a338b6dea139cd3c9a464bc9e32682f34dbfe/bsort-0.1.2-linux-arm64.tar.gz"
      sha256 "d15f9a3c49a09a959a9508b1520a338b6dea139cd3c9a464bc9e32682f34dbfe"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bsort/files/b7431db192b3c63e08fe0b350a234cddd84a24acdcb7983de3ce0ec118d630b0/bsort-0.1.2-linux-x64.tar.gz"
        sha256 "b7431db192b3c63e08fe0b350a234cddd84a24acdcb7983de3ce0ec118d630b0"
      else
        url "https://anoma.ly/release/bsort/files/2c42601cc41bbaf497f66d3b2f04be9613118a40d5e736416227d15c6e7aaaa2/bsort-0.1.2-linux-x64-baseline.tar.gz"
        sha256 "2c42601cc41bbaf497f66d3b2f04be9613118a40d5e736416227d15c6e7aaaa2"
      end
    end
  end

  def install
    bin.install "bsort"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bsort --version")
  end
end
