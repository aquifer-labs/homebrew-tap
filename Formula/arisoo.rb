class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.9"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.9/arisoo-0.5.9-arm64-apple-darwin.tar.gz"
      sha256 "d46bd4d090d8c5ed689e192c416af2fde5e1a80204b908927cfb08e5befa9ea8"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.9", shell_output("#{bin}/arisoo version")
  end
end
