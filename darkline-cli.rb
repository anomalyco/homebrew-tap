class DarklineCli < Formula
  desc "Command-line tools for PDFs"
  homepage "https://anoma.ly/darkline/"
  version "1.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url "https://anoma.ly/release/darkline/cli/stable.json"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end

  on_macos do
    on_arm do
      url "https://anoma.ly/release/darkline/files/292e0e37ca522dbcc299547cb9dadc2c6b00840aaab381c137d29d82e2514503/darkline-1.2.0-darwin-arm64.tar.gz"
      sha256 "292e0e37ca522dbcc299547cb9dadc2c6b00840aaab381c137d29d82e2514503"
    end
    on_intel do
      url "https://anoma.ly/release/darkline/files/e7e6b659a444468aa6559955e4b7f5d1a52d5d00e232465ffea2af8b983fb132/darkline-1.2.0-darwin-x64.tar.gz"
      sha256 "e7e6b659a444468aa6559955e4b7f5d1a52d5d00e232465ffea2af8b983fb132"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/darkline/files/79d1adb206acbabd45ece10065a422ac9fbbfec55be16e53324721ccb79d0b90/darkline-1.2.0-linux-arm64-musl.tar.gz"
      sha256 "79d1adb206acbabd45ece10065a422ac9fbbfec55be16e53324721ccb79d0b90"
    end
    on_intel do
      url "https://anoma.ly/release/darkline/files/e7f681818c94a7b03d9783c211452e1718d290c5eacc29527a793d2f34cf019e/darkline-1.2.0-linux-x64-musl.tar.gz"
      sha256 "e7f681818c94a7b03d9783c211452e1718d290c5eacc29527a793d2f34cf019e"
    end
  end

  def install
    bin.install "darkline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/darkline --version")

    system bin/"darkline", "create", "-o", testpath/"sample.pdf"
    assert_path_exists testpath/"sample.pdf"
    info = JSON.parse(shell_output("#{bin}/darkline info --json #{testpath}/sample.pdf"))
    assert_equal 1, info["page_count"]
  end
end
