class RogueAiBench < Formula
  desc "Benchmark of real rogue-AI incidents: LLM-agent failures replicated beside matched controls"
  homepage "https://jackson-cmd.github.io/rogue-ai-bench/"
  url "https://files.pythonhosted.org/packages/f5/08/ae6e6c29bebf1f1b67c4c7272b7eb7507ad3f1328214b913c089d9a271a8/rogue_ai_bench-0.3.0.tar.gz"
  sha256 "1e028fc43440edce99aaeb5e633f274d09f1e8c579f0401d0e3eca1c991feed6"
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
