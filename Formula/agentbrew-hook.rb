# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.6.1/agentbrew-hook-1.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "a69797a80d51eee7c581d39d3bbf13e43124a517a55b39fecea62820cc8b7965"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.6.1/agentbrew-hook-1.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee7c5575a7b93a2ab7f32853553955a54aa740e964e60620a0d9d562afd27bcd"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
