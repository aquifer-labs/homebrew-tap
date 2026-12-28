class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.5"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.5/arisoo-0.5.5-arm64-apple-darwin.tar.gz"
      sha256 "2df9fdca7ad428eb72a78ddfb7310fec19b5ece5c0f0eba47fc5f71a75f1d0ba"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.5", shell_output("#{bin}/arisoo version")
  end
end
