class Loctree < Formula
  desc "Structural code intelligence for AI agents (loct, loctree, loctree-mcp, loctree-lsp)"
  homepage "https://loct.io"
  version "0.17.9"
  license "BUSL-1.1"

  conflicts_with "loct", because: "both install loct, loctree, loctree-mcp, and loctree-lsp"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.9/loctree-0.17.9-aarch64-apple-darwin.tar.gz"
      sha256 "590f0003bd805d1ee5b43189c47a9164c66f993035474c36a1882187cc9b3b62"
    end

    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.9/loctree-0.17.9-x86_64-apple-darwin.tar.gz"
      sha256 "f976536c1afa39a6bac429be752d8f0ac5b1df2d19e6604989bb812911eb1c88"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.9/loctree-0.17.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f61f9f123581231b2664dc1679f2e5c8f6fbb1ef29dce298ee0e835c77a9a0f3"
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
