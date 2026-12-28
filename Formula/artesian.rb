class Artesian < Formula
  desc "Memory control plane for AI agent loops"
  homepage "https://github.com/aquifer-labs/artesian"
  version "0.8.8"
  license "Apache-2.0"

  # One dependency-free multi-call binary (it links only OS system libraries; rustls, SQLite, and
  # the ONNX runtime are statically bundled). Installed once and symlinked, so the CLI, MCP server,
  # and daemon share a single copy instead of three. No Rust toolchain, no build.
  on_macos do
    on_arm do
      url "https://github.com/aquifer-labs/artesian/releases/download/v0.8.8/artesian-0.8.8-aarch64-apple-darwin.tar.gz"
      sha256 "cac653c8a8c4e9e8ad0fefa1da5e703490dba8e0cb5167464d33f4840e5f7b3e"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/aquifer-labs/artesian/releases/download/v0.8.8/artesian-0.8.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a7464ebbf7ea5f97bab0d5bb2f99ee1f5a3c2846310e0d755b8ca8866d36952"
    end
  end

  def install
    bin.install "artesian"
    # The MCP server and the daemon are the same binary, dispatched by invocation name.
    bin.install_symlink "artesian" => "artesian-mcp"
    bin.install_symlink "artesian" => "artesiand"
  end

  test do
    assert_match "loop", shell_output("#{bin}/artesian --help")
  end
end
