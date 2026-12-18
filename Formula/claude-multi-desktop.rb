class ClaudeMultiDesktop < Formula
  desc "Run multiple Claude Desktop accounts at once, sharing one Claude Code setup"
  homepage "https://jackson-cmd.github.io/claude-multi-desktop/"
  url "https://github.com/jackson-cmd/claude-multi-desktop/archive/refs/tags/v0.1.6.tar.gz"
  sha256 "016a4852a609364297140a1909df30aad93df505e8cd8a61b7852ef4bcc5d170"
  license "MIT"

  depends_on :macos

  def install
    bin.install "claude-multi-desktop"
  end

  def caveats
    <<~EOS
      Add the menu bar app (usage of every account, Settings, one-click Claude updates):
        claude-multi-desktop bar --install

      Or make a launcher for a second account in Terminal, then open it:
        claude-multi-desktop add Work
        claude-multi-desktop open Work
      Log in with the account's email address and the code Claude emails you.

      Step-by-step manual: https://jackson-cmd.github.io/claude-multi-desktop/manual.html

      Unofficial; not affiliated with Anthropic. For legitimate use only, with accounts
      you are entitled to use. Do not use it to get around usage limits or to share accounts.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-multi-desktop version")
  end
end
