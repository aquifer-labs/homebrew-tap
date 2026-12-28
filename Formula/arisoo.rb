class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.7"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.7/arisoo-0.5.7-arm64-apple-darwin.tar.gz"
      sha256 "0330255ee5d0183ca316cf51eac9a1a867225ed98c17cd1d88dd7dc2131ad8d4"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.7", shell_output("#{bin}/arisoo version")
  end
end
