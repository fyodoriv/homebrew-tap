# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.2/agentbrew-hook-1.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "7d080b8f9f8488740442ead8225736a89a7d97fa4794ac7ec6f0a7e23551ef62"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.2/agentbrew-hook-1.10.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e2cf2523d2bb53a7c0941d3f41a696ae81743b5eefaddfca2c9d9dd4a2075ac"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
