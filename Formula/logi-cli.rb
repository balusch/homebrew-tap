class LogiCli < Formula
  desc "CLI tool for Logitech Options+ device management on macOS"
  homepage "https://github.com/balusch/logi-cli"
  url "https://github.com/balusch/logi-cli/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2df9705252ffabbed102a649d4bf9474968ff67ca7575b77d66661b6cf5c16e3"
  license "MIT"

  depends_on :macos
  depends_on "python@3.13"

  def install
    libexec.install "logi.py", "agent.py", "mappings.py", "colors.py"
    (bin/"logi").write_env_script libexec/"logi.py", PATH: "#{Formula["python@3.13"].opt_bin}:$PATH"

    bash_completion.install "completions/logi.bash" => "logi"
    zsh_completion.install "completions/logi.zsh" => "_logi"
  end

  test do
    assert_match "Logitech Options+", shell_output("#{bin}/logi --help")
  end
end
