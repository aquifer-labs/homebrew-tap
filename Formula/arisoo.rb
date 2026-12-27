class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.4"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.4/arisoo-0.5.4-arm64-apple-darwin.tar.gz"
      sha256 "fb886444d768f1f2b7f5593e4ca74adc0f4bc56ccfbd304fa9bc1995bb0ee475"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.4", shell_output("#{bin}/arisoo version")
  end
end
