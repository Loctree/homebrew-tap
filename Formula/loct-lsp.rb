class LoctLsp < Formula
  desc "Language server for Loctree structural code intelligence"
  homepage "https://loct.io"
  version "0.17.7"
  license "BUSL-1.1"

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
