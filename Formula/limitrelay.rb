class Limitrelay < Formula
  desc "AI coding limits under any CLI, with relay and account switching"
  homepage "https://github.com/wasiaxis/limitrelay"
  url "https://github.com/wasiaxis/limitrelay/archive/refs/tags/v0.11.0.tar.gz"
  sha256 "b8ebb83eb5a880a68d1660745c605ce488a0d763a1cbbe759111224b03d91b34"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install Dir["*"], ".claude-plugin"
    bin.install_symlink libexec/"bin/limitrelay.js" => "limitrelay"
    bin.install_symlink libexec/"bin/limitrelay.js" => "lmr"
  end

  def caveats
    <<~EOS
      Turn on the terminal panel with: limitrelay setup
      The panel also needs python3.
    EOS
  end

  test do
    assert_match "limitrelay", shell_output("#{bin}/limitrelay --help")
    assert_match "limitrelay", shell_output("#{bin}/lmr --help")
  end
end
