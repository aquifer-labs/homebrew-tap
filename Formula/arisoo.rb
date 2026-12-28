class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.8"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.8/arisoo-0.5.8-arm64-apple-darwin.tar.gz"
      sha256 "cbb29066bd7581c847d6f9371bfb342c5a9c21e0ce7a65aa4b3c5d44088814a3"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.8", shell_output("#{bin}/arisoo version")
  end
end
