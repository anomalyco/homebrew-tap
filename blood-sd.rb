class BloodSd < Formula
  desc "Find-and-replace CLI with atomic in-place writes, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/blood-sd/files/cee548a8799f3aaa802a82569ebce405a6b9bae8eae41aca39e7491f0b1803cb/blood-sd-0.1.0-macos-arm64.tar.gz"
      sha256 "cee548a8799f3aaa802a82569ebce405a6b9bae8eae41aca39e7491f0b1803cb"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/blood-sd/files/cee548a8799f3aaa802a82569ebce405a6b9bae8eae41aca39e7491f0b1803cb/blood-sd-0.1.0-macos-arm64.tar.gz"
      sha256 "cee548a8799f3aaa802a82569ebce405a6b9bae8eae41aca39e7491f0b1803cb"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/blood-sd/files/36339e01578d8c3f58c5f4d59ce0930ecad64d82dc4e1448c8fba1fceec1b14f/blood-sd-0.1.0-linux-arm64.tar.gz"
      sha256 "36339e01578d8c3f58c5f4d59ce0930ecad64d82dc4e1448c8fba1fceec1b14f"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/blood-sd/files/9c707306b345f15d45b45f68e47bc161d0822f25cc9dd53e1ce338910e24d2d4/blood-sd-0.1.0-linux-x64.tar.gz"
        sha256 "9c707306b345f15d45b45f68e47bc161d0822f25cc9dd53e1ce338910e24d2d4"
      else
        url "https://anoma.ly/release/blood-sd/files/e9464ba36e2ac839a9f84e2ffbb0c0fd59380ec6968644ef5f4f1fe1547b6c5a/blood-sd-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "e9464ba36e2ac839a9f84e2ffbb0c0fd59380ec6968644ef5f4f1fe1547b6c5a"
      end
    end
  end

  def install
    bin.install "blood-sd"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-sd --version")
  end
end
