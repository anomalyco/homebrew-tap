class Bdu < Formula
  desc "Fast disk usage analyzer with streaming TUI written in safe Blood"
  homepage "https://blood-lang.org/bdu"
  version "0.1.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bdu/files/6682382cf00cdbe4f873b40e0b258a0c89f85728498218e5222bca872b7f0594/bdu-0.1.3-macos-arm64.tar.gz"
      sha256 "6682382cf00cdbe4f873b40e0b258a0c89f85728498218e5222bca872b7f0594"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bdu/files/6682382cf00cdbe4f873b40e0b258a0c89f85728498218e5222bca872b7f0594/bdu-0.1.3-macos-arm64.tar.gz"
      sha256 "6682382cf00cdbe4f873b40e0b258a0c89f85728498218e5222bca872b7f0594"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdu/files/d0be544d5ee52f9c232b022215774ec83c603094146a78037a3f793f17754642/bdu-0.1.3-linux-arm64.tar.gz"
      sha256 "d0be544d5ee52f9c232b022215774ec83c603094146a78037a3f793f17754642"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdu/files/f71f66a55a413dc58d6f110ac93d5b9003d0582fa21769a921f28d7a392589b9/bdu-0.1.3-linux-x64.tar.gz"
        sha256 "f71f66a55a413dc58d6f110ac93d5b9003d0582fa21769a921f28d7a392589b9"
      else
        url "https://anoma.ly/release/bdu/files/e1b8500c011cbfaca25ff459d195ca801cfaa009d7b6b797e8b0c8443389e38b/bdu-0.1.3-linux-x64-baseline.tar.gz"
        sha256 "e1b8500c011cbfaca25ff459d195ca801cfaa009d7b6b797e8b0c8443389e38b"
      end
    end
  end

  def install
    bin.install "bdu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bdu --version")
  end
end
