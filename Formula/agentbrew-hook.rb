# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.0.0/agentbrew-hook-3.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "335d6a0c6110ffa93b09e1b4b8bc30d402823ae038a379b828576b16d88b2ac9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.0.0/agentbrew-hook-3.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "42dbbb2e32f29bb5f7a740308f533f3fe5b6452a733859d086b633711063d5a1"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
