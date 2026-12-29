# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.6/agentbrew-hook-3.4.6-aarch64-apple-darwin.tar.gz"
      sha256 "f4dc1e30d8982228e88a30242038cafcf73533b4bf2233e6d079cda9fb130b0f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.6/agentbrew-hook-3.4.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10499c7117abe2600a82b65e3e2c7931e77efc59ca62e53e66510cb6f7f144c1"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
