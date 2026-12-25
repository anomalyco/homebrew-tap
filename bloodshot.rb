class Bloodshot < Formula
  desc "Code-first GPU motion graphics and film studio"
  homepage "https://github.com/anomalyco/bloodshot"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bloodshot/files/89ce6431570308675325668212d357ed29a12c71d841753976cb1698a1199bb4/bloodshot-0.1.1-macos-arm64.tar.gz"
      sha256 "89ce6431570308675325668212d357ed29a12c71d841753976cb1698a1199bb4"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bloodshot/files/89ce6431570308675325668212d357ed29a12c71d841753976cb1698a1199bb4/bloodshot-0.1.1-macos-arm64.tar.gz"
      sha256 "89ce6431570308675325668212d357ed29a12c71d841753976cb1698a1199bb4"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    depends_on "cairo"
    depends_on "ffmpeg"
    depends_on "fontconfig"
    depends_on "freetype"
    depends_on "fribidi"
    depends_on "glu"
    depends_on "harfbuzz"
    depends_on "libexif"
    depends_on "libpng"
    depends_on "libx11"
    depends_on "libxcb"
    depends_on "libxkbcommon"
    depends_on "wayland"
    depends_on "zlib"

    on_intel do
      url "https://anoma.ly/release/bloodshot/files/c7fdf62db2f49ddbc54bb0e33fa558c56d7104f24fbc4f88b9dcc93115a436e9/bloodshot-0.1.1-linux-x64.tar.gz"
      sha256 "c7fdf62db2f49ddbc54bb0e33fa558c56d7104f24fbc4f88b9dcc93115a436e9"
    end
    # Linux on arm is refused by depends_on above; this URL only lets brew load the formula there.
    on_arm do
      url "https://anoma.ly/release/bloodshot/files/c7fdf62db2f49ddbc54bb0e33fa558c56d7104f24fbc4f88b9dcc93115a436e9/bloodshot-0.1.1-linux-x64.tar.gz"
      sha256 "c7fdf62db2f49ddbc54bb0e33fa558c56d7104f24fbc4f88b9dcc93115a436e9"
    end
  end

  def install
    if OS.mac?
      bin.install "bloodshot"
    else
      libexec.install "bloodshot"
      libs = %w[
        cairo ffmpeg fontconfig freetype fribidi glu harfbuzz
        libexif libpng libx11 libxcb libxkbcommon wayland zlib
      ]
      env = { LD_LIBRARY_PATH: libs.map { |name| formula_opt_lib(name).to_s }.join(":") }
      (bin/"bloodshot").write_env_script libexec/"bloodshot", env
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodshot --version")
  end
end
