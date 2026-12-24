class Limitrelay < Formula
  desc "AI coding limits under any CLI, with relay and account switching"
  homepage "https://github.com/wasiaxis/limitrelay"
  url "https://github.com/wasiaxis/limitrelay/archive/refs/tags/v0.13.0.tar.gz"
  sha256 "f920440ba3ea6a53decf9939f97f41ecf48f0feb849b183c6c897c97a9044270"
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
