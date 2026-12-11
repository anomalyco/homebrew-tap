# typed: false
# frozen_string_literal: true

class BloodTools < Formula
  desc "Fast drop-in Unix CLI tools written in safe Blood (bgrep, bfd, bdu, bjq, bawk)"
  homepage "https://blood-lang.org"
  url "https://blood-lang.org/releases/bgrep/v0.1.7/SHA256SUMS.txt"
  version "0.1.2"
  sha256 "db7e9cbd04005c4c5f04ec7ef038f35859ddd2ffd28f4fd79e35f2281be17fb4"
  license "MIT"

  depends_on "anomalyco/tap/bawk"
  depends_on "anomalyco/tap/bdu"
  depends_on "anomalyco/tap/bfd"
  depends_on "anomalyco/tap/bgrep"
  depends_on "anomalyco/tap/bjq"

  def install
    (share/"blood-tools/README.txt").write <<~EOS
      Installed Blood Unix CLI tools:
        - bgrep (ripgrep drop-in)
        - bfd   (fd drop-in)
        - bdu   (du/dust/dua drop-in)
        - bjq   (jq drop-in)
        - bawk  (awk drop-in)

      Upgrade all tools anytime with: brew upgrade
    EOS
  end

  test do
    assert_path_exists share/"blood-tools/README.txt"
  end
end
