class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.1.1"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.1.1/arisoo-0.1.1-arm64-apple-darwin.tar.gz"
      sha256 "39fc0c931c51b99385fed1b37f40e98c5a085e16dee27cdb71b51ee5a13877b0"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.1.1", shell_output("#{bin}/arisoo version")
  end
end
