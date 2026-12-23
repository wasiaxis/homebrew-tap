class Limitrelay < Formula
  desc "AI coding limits under any CLI, with relay and account switching"
  homepage "https://github.com/wasiaxis/limitrelay"
  url "https://github.com/wasiaxis/limitrelay/archive/refs/tags/v0.8.3.tar.gz"
  sha256 "4ad76fa1edab5b60d3c763618afb8b06a78f213f5970c100a0c5306d7a2ee18d"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install Dir["*"], ".claude-plugin"
    bin.install_symlink libexec/"bin/limitrelay.js" => "limitrelay"
  end

  def caveats
    <<~EOS
      Turn on the terminal panel with: limitrelay setup
      The panel also needs python3.
    EOS
  end

  test do
    assert_match "limitrelay", shell_output("#{bin}/limitrelay --help")
  end
end
