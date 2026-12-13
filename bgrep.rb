class Bgrep < Formula
  desc "Drop-in ripgrep replacement written in safe Blood"
  homepage "https://blood-lang.org/bgrep"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bgrep/files/9d1526f038c5941fa3d0f3f05f1dca5ae7b2b843f711e3a8810e407d51f8b13c/bgrep-0.1.7-macos-arm64.tar.gz"
      sha256 "9d1526f038c5941fa3d0f3f05f1dca5ae7b2b843f711e3a8810e407d51f8b13c"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bgrep/files/f2407729f0ca6e494ab48eb5af4e07b35a09fe8fc46e4ffc7de1d285b2927562/bgrep-0.1.7-linux-arm64.tar.gz"
      sha256 "f2407729f0ca6e494ab48eb5af4e07b35a09fe8fc46e4ffc7de1d285b2927562"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bgrep/files/f95c1627615cd89a9d34aee115b8cf7d8f064487a1ad16ab9fc9c154928d2de0/bgrep-0.1.7-linux-x64.tar.gz"
        sha256 "f95c1627615cd89a9d34aee115b8cf7d8f064487a1ad16ab9fc9c154928d2de0"
      else
        url "https://anoma.ly/release/bgrep/files/1e47e72179196abf7af3e059bb47104dd3b5ba4ecb2186163418502eb667327a/bgrep-0.1.7-linux-x64-baseline.tar.gz"
        sha256 "1e47e72179196abf7af3e059bb47104dd3b5ba4ecb2186163418502eb667327a"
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
