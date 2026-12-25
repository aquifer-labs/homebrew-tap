class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.0"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.0/arisoo-0.5.0-arm64-apple-darwin.tar.gz"
      sha256 "57b63f651af2fa018f39e47f9eb2d6a31d2abb686b0daea64c4110018323b3d8"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.0", shell_output("#{bin}/arisoo version")
  end
end
