class LoctLsp < Formula
  desc "Language server for Loctree structural code intelligence"
  homepage "https://loct.io"
  version "0.17.6"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.6/loctree-0.17.6-aarch64-apple-darwin.tar.gz"
      sha256 "4b420a4c0b3d3005f125003c28cba707c2df1ffaa7bfbf1e906c18258c79c4de"
    end

    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.6/loctree-0.17.6-x86_64-apple-darwin.tar.gz"
      sha256 "8367c47757ad6419e0e4cb403d717725e4d455252d4155f4bc5f02eed77ccd9a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Loctree/loctree-release/releases/download/v0.17.6/loctree-0.17.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9cac265a8303c89bb3293f802cfae1b82d218f448f74f3ef8433bb37c073d54"
    end
  end

  def install
    root = Dir.exist?("bin") ? Pathname.new("bin") : Pathname.new(".")
    if (root/"loctree-lsp").exist?
      bin.install (root/"loctree-lsp")
      bin.install_symlink "loctree-lsp" => "loct-lsp"
    else
      bin.install (root/"loct-lsp")
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loct-lsp --version")
    assert_match "Usage", shell_output("#{bin}/loct-lsp --help")
  end
end
