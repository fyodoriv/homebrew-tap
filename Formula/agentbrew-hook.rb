# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.0/agentbrew-hook-3.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "d3f68da9fc91e4de303fcc2c652006840ba5fe160a9b44ec56c2cb3e2004de18"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.0/agentbrew-hook-3.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "04ee5140c3fb4220214446c3d3fa7ee5bcf18d1ed6a769f6cac5f18bf6ad7e52"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
