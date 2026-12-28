# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.2.0/agentbrew-hook-3.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "d5b549f5cde823951ec9f5a819c84695f38b05fcd4954ba44f161ebc674e7e1d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.2.0/agentbrew-hook-3.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f8feda5e556fbffcf578a1f16f9056508801c115439b4b84fa688b67aa9bffdd"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
