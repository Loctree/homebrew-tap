class Loctree < Formula
  desc "Structural code intelligence for AI agents (loct, loctree, loctree-mcp, loctree-lsp)"
  homepage "https://loct.io"
  version "0.17.5"
  license "BUSL-1.1"

  conflicts_with "loct", because: "both install loct, loctree, loctree-mcp, and loctree-lsp"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.5/loctree-0.17.5-aarch64-apple-darwin.tar.gz"
      sha256 "8582a6e2dce4bcbf2184c000e7101924de4800b95f4a59242d62439933548cc8"
    end

    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.5/loctree-0.17.5-x86_64-apple-darwin.tar.gz"
      sha256 "1c1b07fec1ebfbd359d796068453d560277adb3d5626e816c7b3f7f31389edc3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.5/loctree-0.17.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42e935df67e91876200a98a2f3581304519fa5d389cf2ca0c5cc7de3053b1c89"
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
