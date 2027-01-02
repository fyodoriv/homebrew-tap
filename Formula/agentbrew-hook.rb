# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.15/agentbrew-hook-3.8.15-aarch64-apple-darwin.tar.gz"
      sha256 "deddd852a31631738d62d6665312c7bd249361bb3a4aea4d380f6c80687d1b85"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.15/agentbrew-hook-3.8.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e24020c7bcc43f5f4645956216283470099d2ace91fe9fc00fff934d3c41d7ad"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
