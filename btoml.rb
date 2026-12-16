class Btoml < Formula
  desc "TOML to JSON converter, checker and dotted-path query written in safe Blood"
  homepage "https://blood-lang.org/btoml"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/btoml/files/bdba98b2de223b731b684d6dc95eee3ff5a49a2703a23502cc9fd245bd7b2b71/btoml-0.2.0-macos-arm64.tar.gz"
      sha256 "bdba98b2de223b731b684d6dc95eee3ff5a49a2703a23502cc9fd245bd7b2b71"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/btoml/files/bdba98b2de223b731b684d6dc95eee3ff5a49a2703a23502cc9fd245bd7b2b71/btoml-0.2.0-macos-arm64.tar.gz"
      sha256 "bdba98b2de223b731b684d6dc95eee3ff5a49a2703a23502cc9fd245bd7b2b71"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/btoml/files/b1f1a83e1077be6a02ce507477d7ed874e26a96daf799732d40e4997d0a5199b/btoml-0.2.0-linux-arm64.tar.gz"
      sha256 "b1f1a83e1077be6a02ce507477d7ed874e26a96daf799732d40e4997d0a5199b"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/btoml/files/afb619df9cd35dfbcdf5f9132835abb0229ba74c9a7ddff85bf43b6b8687a760/btoml-0.2.0-linux-x64.tar.gz"
        sha256 "afb619df9cd35dfbcdf5f9132835abb0229ba74c9a7ddff85bf43b6b8687a760"
      else
        url "https://anoma.ly/release/btoml/files/da26c3b13b66c9d4bff9f9667f11cad18489ee724f52e8708160b70d959b56bf/btoml-0.2.0-linux-x64-baseline.tar.gz"
        sha256 "da26c3b13b66c9d4bff9f9667f11cad18489ee724f52e8708160b70d959b56bf"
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
