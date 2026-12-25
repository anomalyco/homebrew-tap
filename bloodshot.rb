class Bloodshot < Formula
  desc "Code-first GPU motion graphics and film studio"
  homepage "https://github.com/anomalyco/bloodshot"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bloodshot/files/e75da3d380bf8b440f13800d7ad7148d3d218822aa512d0309d42650c94c9486/bloodshot-0.1.1-macos-arm64.tar.gz"
      sha256 "e75da3d380bf8b440f13800d7ad7148d3d218822aa512d0309d42650c94c9486"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bloodshot/files/e75da3d380bf8b440f13800d7ad7148d3d218822aa512d0309d42650c94c9486/bloodshot-0.1.1-macos-arm64.tar.gz"
      sha256 "e75da3d380bf8b440f13800d7ad7148d3d218822aa512d0309d42650c94c9486"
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
      url "https://anoma.ly/release/bloodshot/files/81e318b5fcd81b150e132d4a982801979933cabb27cb2b17d537fe5045decb1f/bloodshot-0.1.1-linux-x64.tar.gz"
      sha256 "81e318b5fcd81b150e132d4a982801979933cabb27cb2b17d537fe5045decb1f"
    end
    # Linux on arm is refused by depends_on above; this URL only lets brew load the formula there.
    on_arm do
      url "https://anoma.ly/release/bloodshot/files/81e318b5fcd81b150e132d4a982801979933cabb27cb2b17d537fe5045decb1f/bloodshot-0.1.1-linux-x64.tar.gz"
      sha256 "81e318b5fcd81b150e132d4a982801979933cabb27cb2b17d537fe5045decb1f"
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
