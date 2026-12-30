class LoctLsp < Formula
  desc "Language server for Loctree structural code intelligence"
  homepage "https://loct.io"
  version "0.17.9"
  license "BUSL-1.1"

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
