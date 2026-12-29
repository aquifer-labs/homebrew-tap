class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.10"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.10/arisoo-0.5.10-arm64-apple-darwin.tar.gz"
      sha256 "e7e18b56a41cf59de7ad506cdcb83b74fd2651bc6ebe83532d9d5b035b0331d0"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.10", shell_output("#{bin}/arisoo version")
  end
end
