# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.4/agentbrew-hook-2.0.4-aarch64-apple-darwin.tar.gz"
      sha256 "41ffc62162d97ef26da0c3619180fe7076e4a59536b4c06097e962b7c28a84bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.4/agentbrew-hook-2.0.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db107ac58d69706498498e18fa7d38009ded853d259356f5d8f9b13655d5f564"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
