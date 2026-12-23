class Limitrelay < Formula
  desc "AI coding limits under any CLI, with relay and account switching"
  homepage "https://github.com/wasiaxis/limitrelay"
  url "https://github.com/wasiaxis/limitrelay/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "d0cc438a7c17c911f88ba08a50c498b201066b936429a46369d3c1e0093905d8"
  license "MIT"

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
