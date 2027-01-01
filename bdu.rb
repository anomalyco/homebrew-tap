class Bdu < Formula
  desc "Interactive disk usage analyzer, written in Blood"
  homepage "https://blood-lang.org/bdu"
  version "0.1.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bdu/files/ce88200dcaca65d0f1410576fc2d5a9785a3346a9a90b3e82e1ca601cd786f58/bdu-0.1.4-macos-arm64.tar.gz"
      sha256 "ce88200dcaca65d0f1410576fc2d5a9785a3346a9a90b3e82e1ca601cd786f58"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bdu/files/ce88200dcaca65d0f1410576fc2d5a9785a3346a9a90b3e82e1ca601cd786f58/bdu-0.1.4-macos-arm64.tar.gz"
      sha256 "ce88200dcaca65d0f1410576fc2d5a9785a3346a9a90b3e82e1ca601cd786f58"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdu/files/ca6098e20c46495655a4c8edf1202333481e8a7192413ac720ec39c0046383f1/bdu-0.1.4-linux-arm64.tar.gz"
      sha256 "ca6098e20c46495655a4c8edf1202333481e8a7192413ac720ec39c0046383f1"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdu/files/a5af7ca5ec5e1347796ebdaa43351e83d77c5bb2d2980473ba90ff8b1c577530/bdu-0.1.4-linux-x64.tar.gz"
        sha256 "a5af7ca5ec5e1347796ebdaa43351e83d77c5bb2d2980473ba90ff8b1c577530"
      else
        url "https://anoma.ly/release/bdu/files/22cb3d358cc2a6fa406bfb2a4b34294ec3192a3e55b5f6e22a7b1a02dcafae43/bdu-0.1.4-linux-x64-baseline.tar.gz"
        sha256 "22cb3d358cc2a6fa406bfb2a4b34294ec3192a3e55b5f6e22a7b1a02dcafae43"
      end
    end
  end

  def install
    bin.install "bdu"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bdu --version")
  end
end
