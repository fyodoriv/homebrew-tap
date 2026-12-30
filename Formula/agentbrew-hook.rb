# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.2/agentbrew-hook-3.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "b1405135d4031a8b7a48914d105093466895bf5d5f939a34675b78bce1f85c8d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.2/agentbrew-hook-3.6.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "42f82ccbcd95f2317bb349738a91afa11e7a24782c2b33fdc4f387e35e4f5879"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
