# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.7/agentbrew-hook-3.4.7-aarch64-apple-darwin.tar.gz"
      sha256 "40f03c23875645536d1caf20f7d18b0f793fce561ab68379ba7f75cb47951d12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.7/agentbrew-hook-3.4.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9f8ce7577e5f0a86b3e486f169394859aa827650a8928967714db7203b85b279"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
