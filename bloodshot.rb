class Bloodshot < Formula
  desc "Code-first GPU motion graphics and film studio"
  homepage "https://github.com/anomalyco/bloodshot"
  version "0.1.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bloodshot/files/9a9b5a9eac22d4604675dcdb46731542e06eed8762abd054b1802463f34bf0cb/bloodshot-0.1.2-macos-arm64.tar.gz"
      sha256 "9a9b5a9eac22d4604675dcdb46731542e06eed8762abd054b1802463f34bf0cb"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bloodshot/files/9a9b5a9eac22d4604675dcdb46731542e06eed8762abd054b1802463f34bf0cb/bloodshot-0.1.2-macos-arm64.tar.gz"
      sha256 "9a9b5a9eac22d4604675dcdb46731542e06eed8762abd054b1802463f34bf0cb"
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
      url "https://anoma.ly/release/bloodshot/files/37a3842021b63577173ffcdda221608a6ac5f36ffa27f74e648754028fe73e2c/bloodshot-0.1.2-linux-x64.tar.gz"
      sha256 "37a3842021b63577173ffcdda221608a6ac5f36ffa27f74e648754028fe73e2c"
    end
    # Linux on arm is refused by depends_on above; this URL only lets brew load the formula there.
    on_arm do
      url "https://anoma.ly/release/bloodshot/files/37a3842021b63577173ffcdda221608a6ac5f36ffa27f74e648754028fe73e2c/bloodshot-0.1.2-linux-x64.tar.gz"
      sha256 "37a3842021b63577173ffcdda221608a6ac5f36ffa27f74e648754028fe73e2c"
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
