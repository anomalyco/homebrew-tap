class Bpm < Formula
  desc "Process list you can sort, filter, move through and signal, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bpm/files/19e2a05f88a96dea11dccc1ecdb3c4ebabed55821c97c536d0edc5ac87c4dac6/bpm-0.1.1-macos-arm64.tar.gz"
      sha256 "19e2a05f88a96dea11dccc1ecdb3c4ebabed55821c97c536d0edc5ac87c4dac6"
    end
  end

  on_linux do
    on_intel do
      url "https://anoma.ly/release/bpm/files/5dd7513a26b399280e65dddc6a681f5d6e2d453fc401c5723b5fb7c2749369a3/bpm-0.1.1-linux-x64.tar.gz"
      sha256 "5dd7513a26b399280e65dddc6a681f5d6e2d453fc401c5723b5fb7c2749369a3"
    end
  end

  def install
    bin.install "bpm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bpm --version")
  end
end
