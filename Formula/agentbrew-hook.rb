# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.0.1/agentbrew-hook-3.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "3ffced5b114be3f218789555bd6a0c391ed0f66b6c17c28710e7d5e2b884d379"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.0.1/agentbrew-hook-3.0.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cacc0568dd9adeb62bd3d41d5f149abf6687bf6222cb0688d7ba4f8d37d8d2aa"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
