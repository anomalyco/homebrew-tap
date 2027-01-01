class Bfd < Formula
  desc "Parallel file search, written in Blood"
  homepage "https://blood-lang.org/bfd"
  version "0.1.6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bfd/files/e9b04d6431906c1e513b7b2ed2d1c650b913690c9fdc9e9d48440f5d0daf5114/bfd-0.1.6-macos-arm64.tar.gz"
      sha256 "e9b04d6431906c1e513b7b2ed2d1c650b913690c9fdc9e9d48440f5d0daf5114"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bfd/files/e9b04d6431906c1e513b7b2ed2d1c650b913690c9fdc9e9d48440f5d0daf5114/bfd-0.1.6-macos-arm64.tar.gz"
      sha256 "e9b04d6431906c1e513b7b2ed2d1c650b913690c9fdc9e9d48440f5d0daf5114"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bfd/files/5f386076457d0c47c3b88a1bcf5d56b49ecbf9155dda813f3af0ec4faccc0779/bfd-0.1.6-linux-arm64.tar.gz"
      sha256 "5f386076457d0c47c3b88a1bcf5d56b49ecbf9155dda813f3af0ec4faccc0779"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bfd/files/1401e57e6faffb45069f20724a7daac9d8eb24bc8f835cb4cb987085c53bce57/bfd-0.1.6-linux-x64.tar.gz"
        sha256 "1401e57e6faffb45069f20724a7daac9d8eb24bc8f835cb4cb987085c53bce57"
      else
        url "https://anoma.ly/release/bfd/files/ff5e26a1985ce8c75f1486fa392978e481e316fb10a01494c9d77501f39c65e0/bfd-0.1.6-linux-x64-baseline.tar.gz"
        sha256 "ff5e26a1985ce8c75f1486fa392978e481e316fb10a01494c9d77501f39c65e0"
      end
    end
  end

  def install
    bin.install "bfd"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfd --version")
  end
end
