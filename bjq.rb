class Bjq < Formula
  desc "Streaming jq-compatible JSON processor written in safe Blood"
  homepage "https://blood-lang.org/bjq"
  version "0.1.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bjq/files/ea9528183c53e4bb60ba76dd9eb252dc458e75fdb2a05eee6ed27a3794bd94e1/bjq-0.1.2-macos-arm64.tar.gz"
      sha256 "ea9528183c53e4bb60ba76dd9eb252dc458e75fdb2a05eee6ed27a3794bd94e1"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bjq/files/ea9528183c53e4bb60ba76dd9eb252dc458e75fdb2a05eee6ed27a3794bd94e1/bjq-0.1.2-macos-arm64.tar.gz"
      sha256 "ea9528183c53e4bb60ba76dd9eb252dc458e75fdb2a05eee6ed27a3794bd94e1"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bjq/files/27865a29cc932edbf5f8b4791d7190de9bc5b0781dbd7b99c6d795a58f451ca5/bjq-0.1.2-linux-arm64.tar.gz"
      sha256 "27865a29cc932edbf5f8b4791d7190de9bc5b0781dbd7b99c6d795a58f451ca5"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bjq/files/8757312032b4f1be78102a0773683cab7369937d70bacd451622c1c1d7fa939e/bjq-0.1.2-linux-x64.tar.gz"
        sha256 "8757312032b4f1be78102a0773683cab7369937d70bacd451622c1c1d7fa939e"
      else
        url "https://anoma.ly/release/bjq/files/20d6d71c8ceeabf250dbb4a508ef7efd6f6315ac42099fea71f4c82c1f0e35e8/bjq-0.1.2-linux-x64-baseline.tar.gz"
        sha256 "20d6d71c8ceeabf250dbb4a508ef7efd6f6315ac42099fea71f4c82c1f0e35e8"
      end
    end
  end

  def install
    bin.install "bjq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bjq --version")
  end
end
