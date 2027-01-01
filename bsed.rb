class Bsed < Formula
  desc "Stream editor for scripted text edits in the C locale, in Blood"
  homepage "https://blood-lang.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bsed/files/caaec2eb862dd150d214d7268ac317b8c2b45ae5d03782a998cea2e02872085e/bsed-0.1.0-macos-arm64.tar.gz"
      sha256 "caaec2eb862dd150d214d7268ac317b8c2b45ae5d03782a998cea2e02872085e"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bsed/files/caaec2eb862dd150d214d7268ac317b8c2b45ae5d03782a998cea2e02872085e/bsed-0.1.0-macos-arm64.tar.gz"
      sha256 "caaec2eb862dd150d214d7268ac317b8c2b45ae5d03782a998cea2e02872085e"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bsed/files/7f197ad783750d613c2878f6abeed07fcbf381aeb96e2b65b99e616c7cd84cde/bsed-0.1.0-linux-arm64.tar.gz"
      sha256 "7f197ad783750d613c2878f6abeed07fcbf381aeb96e2b65b99e616c7cd84cde"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bsed/files/814dbd953eb691e6fbeab74b8d1f4bbcfc748d78df3d7c716f0cee22c384efa7/bsed-0.1.0-linux-x64.tar.gz"
        sha256 "814dbd953eb691e6fbeab74b8d1f4bbcfc748d78df3d7c716f0cee22c384efa7"
      else
        url "https://anoma.ly/release/bsed/files/73d267fad41e548fc797e638a8c3ba42705c245b698d84ebbf460b2b686442be/bsed-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "73d267fad41e548fc797e638a8c3ba42705c245b698d84ebbf460b2b686442be"
      end
    end
  end

  def install
    bin.install "bsed"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bsed --version")
  end
end
