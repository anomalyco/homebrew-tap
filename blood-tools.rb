class BloodTools < Formula
  desc "Switch everyday Unix tools to their Blood drop-ins with PATH shims"
  homepage "https://blood-lang.org"
  version "0.2.1"
  license "MIT"

  depends_on "anomalyco/tap/bawk"
  depends_on "anomalyco/tap/bdu"
  depends_on "anomalyco/tap/bfd"
  depends_on "anomalyco/tap/bgrep"
  depends_on "anomalyco/tap/bjq"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/blood-tools/files/c70f90fb4babcf4e23041797fcc5b76398ce48a55fea044169d2110606923854/blood-tools-0.2.1-macos-arm64.tar.gz"
      sha256 "c70f90fb4babcf4e23041797fcc5b76398ce48a55fea044169d2110606923854"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/blood-tools/files/c70f90fb4babcf4e23041797fcc5b76398ce48a55fea044169d2110606923854/blood-tools-0.2.1-macos-arm64.tar.gz"
      sha256 "c70f90fb4babcf4e23041797fcc5b76398ce48a55fea044169d2110606923854"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/blood-tools/files/7c5657f6d34f8d52e94e6f2580775b5f2e51a12c33f7adac0303cd7130eacdd0/blood-tools-0.2.1-linux-arm64.tar.gz"
      sha256 "7c5657f6d34f8d52e94e6f2580775b5f2e51a12c33f7adac0303cd7130eacdd0"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/blood-tools/files/68f30b45c687f32ee030c7a5ea9a73f1b4c641477d9ea76afbfe3021d35759a8/blood-tools-0.2.1-linux-x64.tar.gz"
        sha256 "68f30b45c687f32ee030c7a5ea9a73f1b4c641477d9ea76afbfe3021d35759a8"
      else
        url "https://anoma.ly/release/blood-tools/files/fd009d68242757cd120d7213484f249a23ee31af8e2cc70420726a57bb40f950/blood-tools-0.2.1-linux-x64-baseline.tar.gz"
        sha256 "fd009d68242757cd120d7213484f249a23ee31af8e2cc70420726a57bb40f950"
      end
    end
  end

  def install
    bin.install "blood-tools"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-tools --version")
  end
end
