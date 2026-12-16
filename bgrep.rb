class Bgrep < Formula
  desc "Drop-in ripgrep replacement written in safe Blood"
  homepage "https://blood-lang.org/bgrep"
  version "0.1.9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bgrep/files/dee688d0274f37107aac96eafc5f37cba7df2dbac00aa06e11bc685c518c37d1/bgrep-0.1.9-macos-arm64.tar.gz"
      sha256 "dee688d0274f37107aac96eafc5f37cba7df2dbac00aa06e11bc685c518c37d1"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bgrep/files/dee688d0274f37107aac96eafc5f37cba7df2dbac00aa06e11bc685c518c37d1/bgrep-0.1.9-macos-arm64.tar.gz"
      sha256 "dee688d0274f37107aac96eafc5f37cba7df2dbac00aa06e11bc685c518c37d1"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bgrep/files/ed2705dd278fcbf027e82de9860c0a25935fba0586cabb504ddf240d2f95bea4/bgrep-0.1.9-linux-arm64.tar.gz"
      sha256 "ed2705dd278fcbf027e82de9860c0a25935fba0586cabb504ddf240d2f95bea4"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bgrep/files/329abdc0d96467cb97d56cbfdc4f8c64dff051c97ae284deccbf1e81ac6d37fb/bgrep-0.1.9-linux-x64.tar.gz"
        sha256 "329abdc0d96467cb97d56cbfdc4f8c64dff051c97ae284deccbf1e81ac6d37fb"
      else
        url "https://anoma.ly/release/bgrep/files/5978cab207bc2549862cc77b6cad35e3d65152338894b054bedbbc08f52f4802/bgrep-0.1.9-linux-x64-baseline.tar.gz"
        sha256 "5978cab207bc2549862cc77b6cad35e3d65152338894b054bedbbc08f52f4802"
      end
    end
  end

  def install
    bin.install "bgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bgrep --version")
  end
end
