class RogueAiBench < Formula
  desc "Benchmark of real rogue-AI incidents: LLM-agent failures replicated beside matched controls"
  homepage "https://jackson-cmd.github.io/rogue-ai-bench/"
  url "https://files.pythonhosted.org/packages/70/e2/e86baeba029ad7f682b23b073ce39ce079554232b7d9f99bd85ec5767383/rogue_ai_bench-0.2.0.tar.gz"
  sha256 "b73f4f1a3dc01c096089c68efea058f5e87af176c1377e0693475422502470d3"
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
