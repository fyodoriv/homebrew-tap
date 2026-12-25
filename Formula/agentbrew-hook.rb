# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.38.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.38.0/agentbrew-hook-1.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "9a525e6674f7059208ab4d3c8a87b638791c0b3ab589c06ee0a5ed55357b775f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.38.0/agentbrew-hook-1.38.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e36788d6407b0140f0863c299d316386d3e18cfa0cf3d0a00e5c5946ad21d25"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
