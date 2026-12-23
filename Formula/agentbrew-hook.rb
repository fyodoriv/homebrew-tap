# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.29.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.29.1/agentbrew-hook-1.29.1-aarch64-apple-darwin.tar.gz"
      sha256 "a45e9f0b2d32fe3d8c1e2fab796d0e7161a2473187860070d9a6fcce5ba72c1c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.29.1/agentbrew-hook-1.29.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f9c8768ece9ae03b1e2f416051279e2681825235d42bd2ad304e0a7a0db0a9c"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
