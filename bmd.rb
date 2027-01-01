class Bmd < Formula
  desc "Markdown and GFM renderer for terminals and HTML5, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bmd/files/9efabafac967f1dbcab341c017af242e9d17e7c426130272e37cb18d8a1bb4bc/bmd-0.1.0-macos-arm64.tar.gz"
      sha256 "9efabafac967f1dbcab341c017af242e9d17e7c426130272e37cb18d8a1bb4bc"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bmd/files/9efabafac967f1dbcab341c017af242e9d17e7c426130272e37cb18d8a1bb4bc/bmd-0.1.0-macos-arm64.tar.gz"
      sha256 "9efabafac967f1dbcab341c017af242e9d17e7c426130272e37cb18d8a1bb4bc"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bmd/files/0b6f6af0b5fb9a59ddfd6506602b051837282dc9413a6587736156e3e936c4b1/bmd-0.1.0-linux-arm64.tar.gz"
      sha256 "0b6f6af0b5fb9a59ddfd6506602b051837282dc9413a6587736156e3e936c4b1"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bmd/files/46ee98cc54d3dfa2ff97db523396d5a76f8f79a98e507a8a75e86d230a58d0e6/bmd-0.1.0-linux-x64.tar.gz"
        sha256 "46ee98cc54d3dfa2ff97db523396d5a76f8f79a98e507a8a75e86d230a58d0e6"
      else
        url "https://anoma.ly/release/bmd/files/ed236e2498e015be371955402225fcad744a9130c862f5d0f9c1e2a738da5d3a/bmd-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "ed236e2498e015be371955402225fcad744a9130c862f5d0f9c1e2a738da5d3a"
      end
    end
  end

  def install
    bin.install "bmd"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bmd --version")
  end
end
