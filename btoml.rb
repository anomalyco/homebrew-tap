class Btoml < Formula
  desc "TOML to JSON converter, checker and dotted-path query written in safe Blood"
  homepage "https://blood-lang.org/btoml"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/btoml/files/2cbb620fc1a4d895cc0bba31684ff82119602db43f426c3adf3c9b4af67e0328/btoml-0.1.0-macos-arm64.tar.gz"
      sha256 "2cbb620fc1a4d895cc0bba31684ff82119602db43f426c3adf3c9b4af67e0328"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/btoml/files/7703dd138ce90e5956df8de131abfb0908531f94f49d7a7006b8a88d23035c8a/btoml-0.1.0-linux-arm64.tar.gz"
      sha256 "7703dd138ce90e5956df8de131abfb0908531f94f49d7a7006b8a88d23035c8a"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/btoml/files/bde5b9f8f43552da0896abb7aab421fe3903afdbb8ef84f65afc98e7d67b97d5/btoml-0.1.0-linux-x64.tar.gz"
        sha256 "bde5b9f8f43552da0896abb7aab421fe3903afdbb8ef84f65afc98e7d67b97d5"
      else
        url "https://anoma.ly/release/btoml/files/ea880c221cf9f3b072aaafa27978b97cef2562201999af88ab0026b4d859bf2e/btoml-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "ea880c221cf9f3b072aaafa27978b97cef2562201999af88ab0026b4d859bf2e"
      end
    end
  end

  def install
    bin.install "btoml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/btoml --version")
  end
end
