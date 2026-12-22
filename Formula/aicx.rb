class Aicx < Formula
  desc "Search AI agent session history from the command line or MCP"
  homepage "https://github.com/Loctree/aicx"
  version "0.17.5"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.5/aicx-v0.17.5-aarch64-apple-darwin-slim.zip"
      sha256 "53599580b5456870a37e593824a32c0f9de551e47c6153c2a7724b0186af77e9"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.5/aicx-v0.17.5-x86_64-apple-darwin-slim.zip"
      sha256 "b7654503ff1f5c77fda0ff41e1410d404e08c3a025b059b5052ab700c566a9cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.5/aicx-v0.17.5-aarch64-linux-gnu-slim.tar.gz"
      sha256 "630bd57c99073da9f681d95d796a168ed5a7eb9d3ceffd26f0ba00b7365d1406"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.5/aicx-v0.17.5-x86_64-linux-gnu-slim.tar.gz"
      sha256 "d26ca4e52b0511f052d28360bf4a6f85d7f53bd108b89f61084c1e8e01d69836"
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
