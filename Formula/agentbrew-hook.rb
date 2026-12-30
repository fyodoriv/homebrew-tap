# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.7.3/agentbrew-hook-3.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "4fb24945afe1ed83acc92a99eb62eb62f6546dd7d7ca2ba223289a2a3693e745"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.7.3/agentbrew-hook-3.7.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f53f97f15a34481f5e8dd523871e7c05bd0a55e04cf068daae333a3aa687ead"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
