class Aicx < Formula
  desc "Search AI agent session history from the command line or MCP"
  homepage "https://github.com/Loctree/aicx"
  version "0.17.4"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.4/aicx-v0.17.4-aarch64-apple-darwin-slim.zip"
      sha256 "4ca2a4bcf1de4e2aa2506bd2b2e633bc7db0b32632591fff215824c484c956bd"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.4/aicx-v0.17.4-x86_64-apple-darwin-slim.zip"
      sha256 "3c245a06c76e71490bb9e681628c6ebdfd51edd90ad72202ee8a5dd9cff94ac3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.4/aicx-v0.17.4-aarch64-linux-gnu-slim.tar.gz"
      sha256 "93dfe2876a778efa1cad8dd84eb6fed20e8ed3656d57f995bec7ad9e2625cb61"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.4/aicx-v0.17.4-x86_64-linux-gnu-slim.tar.gz"
      sha256 "d2ca40251e2828da816fcf22f7ecbec69ddc979e7ae7b73da2571c6a0bdc2a54"
    end
  end

  def install
    bin.install "aicx", "aicx-mcp"
  end

  test do
    %w[aicx aicx-mcp].each do |exe|
      assert_match version.to_s, shell_output("#{bin}/#{exe} --version")
    end
  end
end
