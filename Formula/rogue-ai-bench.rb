class RogueAiBench < Formula
  desc "Benchmark of real rogue-AI incidents: LLM-agent failures replicated beside matched controls"
  homepage "https://jackson-cmd.github.io/rogue-ai-bench/"
  url "https://files.pythonhosted.org/packages/c8/b2/280907df117bbaf8a35ec01dedab589c2eb0e622723d57d6485cf5313dae/rogue_ai_bench-0.3.1.tar.gz"
  sha256 "f8d25a487a93a7b54f827982b8ee424900feee385bf4d92eb2eefeb5e74bacb5"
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
