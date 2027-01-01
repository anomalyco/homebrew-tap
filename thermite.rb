class Thermite < Formula
  desc "Infrastructure as code for agents"
  homepage "https://github.com/anomalyco/thermite"
  version "0.0.8"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://anoma.ly/release/thermite/files/c30f9865b18853abc17760d65db8231967a1ef6aa26be223693e547a1c8e13c7/thermite-macos-arm64.tar.gz"
      sha256 "c30f9865b18853abc17760d65db8231967a1ef6aa26be223693e547a1c8e13c7"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/thermite/files/c30f9865b18853abc17760d65db8231967a1ef6aa26be223693e547a1c8e13c7/thermite-macos-arm64.tar.gz"
      sha256 "c30f9865b18853abc17760d65db8231967a1ef6aa26be223693e547a1c8e13c7"
    end
  end

  on_linux do
    on_intel do
      url "https://anoma.ly/release/thermite/files/ba5d2b91671ca65a9bb2795f146a4a651f730551dd3e8851811a63fd39234e71/thermite-linux-x64.tar.gz"
      sha256 "ba5d2b91671ca65a9bb2795f146a4a651f730551dd3e8851811a63fd39234e71"
    end
    on_arm do
      url "https://anoma.ly/release/thermite/files/443339ccb90460f0daea8bf00ac193e6b06589b2abd9b3a25db6a31b39e2e391/thermite-linux-arm64.tar.gz"
      sha256 "443339ccb90460f0daea8bf00ac193e6b06589b2abd9b3a25db6a31b39e2e391"
    end
  end

  def install
    bin.install "thermite"
  end

  test do
    assert_equal "thermite #{version}", shell_output("#{bin}/thermite --version").strip
  end
end
