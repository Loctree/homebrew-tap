class Aicx < Formula
  desc "Search AI agent session history from a terminal or MCP"
  homepage "https://github.com/Loctree/aicx"
  version "0.17.6"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.6/aicx-v0.17.6-aarch64-apple-darwin-slim.zip"
      sha256 "821f3d09a87eeb2488b934858450de3adc6fc11b490f23c211b098118662f067"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.6/aicx-v0.17.6-x86_64-apple-darwin-slim.zip"
      sha256 "b4fd69e2148f134ff42307d729d933f393ced312db4a6e790aa7d83ea18c07c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.6/aicx-v0.17.6-aarch64-linux-gnu-slim.tar.gz"
      sha256 "95960eca9ddfb8421b39e6345270526a57141f43d09ada51d4513400ebf2b882"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.6/aicx-v0.17.6-x86_64-linux-gnu-slim.tar.gz"
      sha256 "c441abc040c4d6e61f75f7d541fad9715357bdd7573921e696faa192d7d81ce6"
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
