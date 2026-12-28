class Arisoo < Formula
  desc "Native Swift 6.4 Data Lakehouse Engine for DuckDB and DuckLake"
  homepage "https://github.com/aquifer-labs/arisoo"
  version "0.5.6"
  license "MIT"

  depends_on "duckdb"

  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/arisoo/releases/download/v0.5.6/arisoo-0.5.6-arm64-apple-darwin.tar.gz"
      sha256 "2ec2648207d07358ec29811adcc54ebfe3514388d997bbdeac4f349d089af89a"
    end
  end

  def install
    bin.install "arisoo"
  end

  test do
    assert_match "arisoo 0.5.6", shell_output("#{bin}/arisoo version")
  end
end
