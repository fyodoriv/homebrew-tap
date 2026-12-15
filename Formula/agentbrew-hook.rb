# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.4/agentbrew-hook-1.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "2a8fa68db193cf3865d247a4b1cfc3e439d3179678872d20ae263e72099e248a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.4/agentbrew-hook-1.1.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e607a9ffc2d77448a20758e19bd613ae0f1d95d25ddb06aa898dd7450207471a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
