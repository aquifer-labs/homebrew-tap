class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.1"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.1/arisoo-0.5.1-arm64-apple-darwin.tar.gz"
      sha256 "7e048f53b045075d0a28b759707e119581c1e60fcfcaa31cd7051960d5fffe15"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.1", shell_output("#{bin}/arisoo version")
  end
end
