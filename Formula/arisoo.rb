class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.5"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.5/arisoo-0.5.5-arm64-apple-darwin.tar.gz"
      sha256 "edc3fa4b1afa34d1282ed5b1e872ce40ad8643dda3ae7d914ec62c97a1007965"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.5", shell_output("#{bin}/arisoo version")
  end
end
