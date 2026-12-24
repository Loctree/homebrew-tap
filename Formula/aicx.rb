class Aicx < Formula
  desc "Search AI agent session history from a terminal or MCP"
  homepage "https://github.com/Loctree/aicx"
  version "0.17.7"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.7/aicx-v0.17.7-aarch64-apple-darwin-slim.zip"
      sha256 "25d0033a2180eec2871beaecfa78e0c6f851274d85b27b8d0a97a7108a37a8d6"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.7/aicx-v0.17.7-x86_64-apple-darwin-slim.zip"
      sha256 "ed1bbe452640ad954cdc9532c2df0fc784d4ff685d06231a6ac4e5290a165bd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.7/aicx-v0.17.7-aarch64-linux-gnu-slim.tar.gz"
      sha256 "eab88a0e183ddb63798dc835c2146670536c6984f679bef0e9127ac938aa1f23"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.7/aicx-v0.17.7-x86_64-linux-gnu-slim.tar.gz"
      sha256 "775789bd301343148635190f951a3d018fbf476ba9be1feb6c7cbb246260d631"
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
