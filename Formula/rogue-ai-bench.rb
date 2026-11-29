class RogueAiBench < Formula
  desc "Benchmark of real rogue-AI incidents: LLM-agent failures replicated beside matched controls"
  homepage "https://jackson-cmd.github.io/rogue-ai-bench/"
  url "https://files.pythonhosted.org/packages/d4/75/bfc5dac53f7b8a0bfbc1c84968f6729a3ba5badeb9074c647e7978728be0/rogue_ai_bench-0.3.2.tar.gz"
  sha256 "60a9fcf630218bc4d209f816d371753a231b8e3cb8350f2fceb52e07fdfbaccd"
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
