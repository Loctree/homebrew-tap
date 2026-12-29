class LoctLsp < Formula
  desc "Language server for Loctree structural code intelligence"
  homepage "https://loct.io"
  version "0.17.8"
  license "BUSL-1.1"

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
