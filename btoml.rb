class Btoml < Formula
  desc "TOML checker, query tool and JSON converter, written in Blood"
  homepage "https://blood-lang.org"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/btoml/files/4d0166fe7a53046a2a534116eefe2cd6fa216b16370d1943360eea7a7eba84a0/btoml-0.2.1-macos-arm64.tar.gz"
      sha256 "4d0166fe7a53046a2a534116eefe2cd6fa216b16370d1943360eea7a7eba84a0"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/btoml/files/4d0166fe7a53046a2a534116eefe2cd6fa216b16370d1943360eea7a7eba84a0/btoml-0.2.1-macos-arm64.tar.gz"
      sha256 "4d0166fe7a53046a2a534116eefe2cd6fa216b16370d1943360eea7a7eba84a0"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/btoml/files/a6d4bfa3b8bfa8b058d1ea80e7ef4a782b386c62209df5a6da2826bebefcd742/btoml-0.2.1-linux-arm64.tar.gz"
      sha256 "a6d4bfa3b8bfa8b058d1ea80e7ef4a782b386c62209df5a6da2826bebefcd742"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/btoml/files/aeb6b228c4a8846b44c3a0924dff25ed182eed91ca158ba078aad6325fff8c58/btoml-0.2.1-linux-x64.tar.gz"
        sha256 "aeb6b228c4a8846b44c3a0924dff25ed182eed91ca158ba078aad6325fff8c58"
      else
        url "https://anoma.ly/release/btoml/files/1c9eac2977b31d048f9d1c0c92c283f5fa650c00251d2e4aa1b373ae46db63e2/btoml-0.2.1-linux-x64-baseline.tar.gz"
        sha256 "1c9eac2977b31d048f9d1c0c92c283f5fa650c00251d2e4aa1b373ae46db63e2"
      end
    end
  end

  def install
    bin.install "btoml"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/btoml --version")
  end
end
