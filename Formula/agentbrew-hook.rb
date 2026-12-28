# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.3/agentbrew-hook-3.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "5abc7aead83ea3712a9f7b74123823c41606dad42f5cb5c53605cf18f4ab9d0f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.3/agentbrew-hook-3.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec2b9767515daa52e7b8eabe633b3d1880d574d78bdfdfacff1da70a029477f0"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
