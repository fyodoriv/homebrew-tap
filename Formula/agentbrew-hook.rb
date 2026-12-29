# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.0/agentbrew-hook-3.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "c7af09cce47d6fbce960c63108ff4b1ee32c1a5c34ec84efbfccf2cbb3e64c7c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.0/agentbrew-hook-3.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0f876c6f45dc99cbacc88d8c6d58e3d51803b2472e3495122ecc065729d47f70"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
