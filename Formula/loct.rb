class Loct < Formula
  desc "Structural code intelligence for AI agents (loct, loctree, loctree-mcp, loctree-lsp)"
  homepage "https://loct.io"
  version "0.17.4"
  license "BUSL-1.1"

  conflicts_with "loctree", because: "both install loct, loctree, loctree-mcp, and loctree-lsp"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.4/loctree-0.17.4-aarch64-apple-darwin.tar.gz"
      sha256 "17025da6cf67c1144a21ba771424d0c25b046514c81740dc415f010984e2aef8"
    end

    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.4/loctree-0.17.4-x86_64-apple-darwin.tar.gz"
      sha256 "204452e04d69d31b390da2c58f88c3670b738e482e765a133ebea2e9d14ee292"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.4/loctree-0.17.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16b2c1b8a6214b5fe59803e6b3219cd39d8956eb2701508041850f26735ca7f8"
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
