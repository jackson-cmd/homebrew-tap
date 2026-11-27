class ClaudeMultiDesktop < Formula
  desc "Run multiple Claude Desktop accounts at once, sharing one Claude Code setup"
  homepage "https://jackson-cmd.github.io/claude-multi-desktop/"
  url "https://github.com/jackson-cmd/claude-multi-desktop/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "4d0dc7d66cb416a4f212be0853a87e900a8be9160b918c017af7edbd59239af4"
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

      Give a launcher your own Claude icon with a letter badge, or any picture:
        claude-multi-desktop add Personal --icon claude

      Unofficial; not affiliated with Anthropic. For legitimate use only, with accounts
      you are entitled to use. Do not use it to get around usage limits or to share accounts.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude-multi-desktop version")
  end
end
