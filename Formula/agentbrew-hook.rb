# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.7.2/agentbrew-hook-3.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "50c4c907162fddd7d52e8305dd8b52b78de5b73b8496aa0899ed4c47ccdc9a06"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.7.2/agentbrew-hook-3.7.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "30e683fc9b3d3b4ec6c60a4ad3373fa4d8f43c4effe66632a1e97cc8959c37d6"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
