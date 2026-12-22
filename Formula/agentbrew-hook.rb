# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.20.0/agentbrew-hook-1.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "1502731c7ef05c43b70ad22f63026964503d22d046f095c4816a14c3b428889f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.20.0/agentbrew-hook-1.20.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c17df4b12601532437a6c7295c2d351cf153277bcb1a5e19a069681041e5b4cf"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
