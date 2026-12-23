class Thermite < Formula
  desc "Infrastructure as code for agents"
  homepage "https://github.com/anomalyco/thermite"
  version "0.0.7"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://anoma.ly/release/thermite/files/2fec547a3bb6866ee873337d1f27739718d630ce4a63de40e43ac8c1bee65875/thermite-macos-arm64.tar.gz"
      sha256 "2fec547a3bb6866ee873337d1f27739718d630ce4a63de40e43ac8c1bee65875"
    end
  end

  on_linux do
    on_intel do
      url "https://anoma.ly/release/thermite/files/bf7acb442f743f5ea8040ac7525b4f660af12f13437eac268d9e4c0cc311e3ea/thermite-linux-x64.tar.gz"
      sha256 "bf7acb442f743f5ea8040ac7525b4f660af12f13437eac268d9e4c0cc311e3ea"
    end
    on_arm do
      url "https://anoma.ly/release/thermite/files/179e11edc7fb3a52c0ce998f90e09bf2a2dfbbbab8e293e291f7b854c3d7008e/thermite-linux-arm64.tar.gz"
      sha256 "179e11edc7fb3a52c0ce998f90e09bf2a2dfbbbab8e293e291f7b854c3d7008e"
    end
  end

  def install
    bin.install "thermite"
  end

  test do
    assert_equal "thermite #{version}", shell_output("#{bin}/thermite --version").strip
  end
end
