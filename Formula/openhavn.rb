class Openhavn < Formula
  desc "The Agent Harbor - fleet governor for the agents you already run"
  homepage "https://github.com/aquifer-labs/openhavn"
  version "0.1.0"
  license "Apache-2.0"

  # One dependency-free binary: CLI, receipt tooling, and the MCP server in a single
  # `openhavn` executable. No Rust toolchain, no build, no daemon.
  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/openhavn/releases/download/v0.1.0/openhavn-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "1e21d261cdab7f4174a6deadab61b5a300af0eb5071a16ebcda565052f1356ba"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/aquifer-labs/openhavn/releases/download/v0.1.0/openhavn-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5e5a968c20ddca19d43eec6d00ca4bfa346986130463448a11f3795bb283285"
    end
  end

  def install
    bin.install "openhavn"
  end

  test do
    assert_match "receipts", shell_output("#{bin}/openhavn --help")
  end
end
