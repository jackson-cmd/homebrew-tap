class ClaudeMultiDesktop < Formula
  desc "Run multiple Claude Desktop accounts at once, sharing one Claude Code setup"
  homepage "https://jackson-cmd.github.io/claude-multi-desktop/"
  url "https://github.com/jackson-cmd/claude-multi-desktop/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "41c719ec90c7beeccf0a543e57fc71fb896ff8767a609b69c3f0cca582c6d382"
  license "MIT"

  depends_on :macos

  def install
    bin.install "claude-multi-desktop"
  end

  def caveats
    <<~EOS
      Make a launcher for a second account, then open it and sign in:
        claude-multi-desktop add Work
        claude-multi-desktop open Work

      Unofficial; not affiliated with Anthropic. For legitimate use only, with accounts
      you are entitled to use. Do not use it to get around usage limits or to share accounts.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-multi-desktop version")
  end
end
