class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.3"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.3/arisoo-0.5.3-arm64-apple-darwin.tar.gz"
      sha256 "0c787e7b67d7741f18fce18a44af967623b1c802744901df034b8cc51ffa5b21"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.3", shell_output("#{bin}/arisoo version")
  end
end
