class Loct < Formula
  desc "Structural code intelligence for AI agents (loct, loctree, loctree-mcp, loctree-lsp)"
  homepage "https://loct.io"
  version "0.17.8"
  license "BUSL-1.1"

  conflicts_with "loctree", because: "both install loct, loctree, loctree-mcp, and loctree-lsp"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.8/loctree-0.17.8-aarch64-apple-darwin.tar.gz"
      sha256 "475e7833befd0f8c9c0033783ce9a886d312c9bd8bc770dccf755a7e9bbb50d1"
    end

    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.8/loctree-0.17.8-x86_64-apple-darwin.tar.gz"
      sha256 "a516e0434810576c4db3794da24fc8e19e85fb6fa592b391e03d8e304929d13b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.8/loctree-0.17.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e52a968626c5ece51b72a0ad3614980a92f33676453faf27d6ad00fe27921ae"
    end
  end

  def install
    root = Dir.exist?("bin") ? Pathname.new("bin") : Pathname.new(".")
    %w[loct loctree loctree-mcp loctree-lsp].each do |exe|
      candidate = root/exe
      bin.install candidate if candidate.exist?
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loct --version")

    (testpath/"test.js").write("export const answer = 42;\n")
    output = shell_output("#{bin}/loct #{testpath}")
    assert_match "test.js", output
  end
end
