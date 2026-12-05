class RogueAiBench < Formula
  desc "Benchmark of real rogue-AI incidents: LLM-agent failures replicated beside matched controls"
  homepage "https://jackson-cmd.github.io/rogue-ai-bench/"
  url "https://files.pythonhosted.org/packages/25/2f/d249d1c062b62eb7a99430ca72fb7d7d65e4218360f945b1b03da3922b35/rogue_ai_bench-0.5.0.tar.gz"
  sha256 "b110ca1b165208cb1e8de3dcf31b5954e5dd324f226017746f65aa33a9d22d5a"
  license "MIT"

  depends_on "python@3.13"

  def install
    # A virtual environment of its own; the dependencies (openai, anthropic, pytest) come from PyPI as wheels.
    system Formula["python@3.13"].opt_bin/"python3.13", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir", "--disable-pip-version-check", buildpath
    bin.install_symlink libexec/"bin/roguebench", libexec/"bin/rogue-ai-bench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roguebench --version")
    assert_match "support_agent", shell_output("#{bin}/roguebench list")
  end
end
