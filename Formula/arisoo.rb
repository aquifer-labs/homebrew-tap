class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.2"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.2/arisoo-0.5.2-arm64-apple-darwin.tar.gz"
      sha256 "17ab52e90f142a9515b2401a8f99a8ebc65d711782590742ff8ed1814561fb6a"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.2", shell_output("#{bin}/arisoo version")
  end
end
