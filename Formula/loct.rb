class Loct < Formula
  desc "Structural code intelligence for AI agents (loct, loctree, loctree-mcp, loctree-lsp)"
  homepage "https://loct.io"
  version "0.17.7"
  license "BUSL-1.1"

  conflicts_with "loctree", because: "both install loct, loctree, loctree-mcp, and loctree-lsp"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.7/loctree-0.17.7-aarch64-apple-darwin.tar.gz"
      sha256 "009cb95fa939b4e45cb2645954bd37158190bdd794416dc0473d04f0699bb337"
    end

    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.7/loctree-0.17.7-x86_64-apple-darwin.tar.gz"
      sha256 "a332e0e20a6068d45d8e32387a789215f93c6370b98043c46b603de069795031"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.7/loctree-0.17.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0be07eaedeffa3ccbd689c0f219a4ede776ba83e84292d0897bf7522af40e1e"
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
