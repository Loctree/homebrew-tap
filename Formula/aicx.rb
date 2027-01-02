class Aicx < Formula
  desc "Search AI agent session history from a terminal or MCP"
  homepage "https://github.com/Loctree/aicx"
  version "0.17.8"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.8/aicx-v0.17.8-aarch64-apple-darwin-slim.zip"
      sha256 "3ca87691fa94806ceae7bc48b7e136622219c962e12a20fa753efd013721a3cb"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.8/aicx-v0.17.8-x86_64-apple-darwin-slim.zip"
      sha256 "0c3f8b7de6a8a0c7d5f5e8dca3c70ac29bf559ec2aaeb94509a2c5e14630e9a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.8/aicx-v0.17.8-aarch64-linux-gnu-slim.tar.gz"
      sha256 "5314323391522d1e07fda5013bbe2a26f8f469b401e5308b980505c32dcae9cd"
    end

    on_intel do
      url "https://github.com/Loctree/aicx/releases/download/v0.17.8/aicx-v0.17.8-x86_64-linux-gnu-slim.tar.gz"
      sha256 "b0fa950b5d05e017b5830089f392def84d92c97d7d2c30364c02caabf8e4b02d"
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
