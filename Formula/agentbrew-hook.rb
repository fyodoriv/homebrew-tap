# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.12/agentbrew-hook-3.8.12-aarch64-apple-darwin.tar.gz"
      sha256 "2e995052f3c3c54c0cd1689e474d7e9118eb16c2f6bae2da731c054a74030dec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.12/agentbrew-hook-3.8.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe23c3ead2a103c62a78c3513f46a67752b4884bfc599dff510c780e75699f50"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
