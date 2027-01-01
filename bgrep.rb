class Bgrep < Formula
  desc "Recursive text search, written in Blood"
  homepage "https://blood-lang.org/bgrep"
  version "0.1.10"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bgrep/files/0c436e279add15a3bb5e9a547312d3ff6b9034467e99aa0b59855079631b0e14/bgrep-0.1.10-macos-arm64.tar.gz"
      sha256 "0c436e279add15a3bb5e9a547312d3ff6b9034467e99aa0b59855079631b0e14"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bgrep/files/0c436e279add15a3bb5e9a547312d3ff6b9034467e99aa0b59855079631b0e14/bgrep-0.1.10-macos-arm64.tar.gz"
      sha256 "0c436e279add15a3bb5e9a547312d3ff6b9034467e99aa0b59855079631b0e14"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bgrep/files/9ab7c8fe4a8b04a9afde40ea20c7e4074b006b4010646295103f9df4644aa083/bgrep-0.1.10-linux-arm64.tar.gz"
      sha256 "9ab7c8fe4a8b04a9afde40ea20c7e4074b006b4010646295103f9df4644aa083"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bgrep/files/b477dbabfda824286126ef0ed7a30c7c1de538077ebd3ce8fd22e9ad1c42a38d/bgrep-0.1.10-linux-x64.tar.gz"
        sha256 "b477dbabfda824286126ef0ed7a30c7c1de538077ebd3ce8fd22e9ad1c42a38d"
      else
        url "https://anoma.ly/release/bgrep/files/e5c87917cd11b1752a6c39b9fd8eb9fde6b66d189ff7e292884d440cb9a72e91/bgrep-0.1.10-linux-x64-baseline.tar.gz"
        sha256 "e5c87917cd11b1752a6c39b9fd8eb9fde6b66d189ff7e292884d440cb9a72e91"
      end
    end
  end

  def install
    bin.install "bgrep"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bgrep --version")
  end
end
