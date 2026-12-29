# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.0/agentbrew-hook-3.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "e1413550fb1238c9facda9569225e9fdf3a9dc30831a83a733f556289ec90440"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.0/agentbrew-hook-3.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "52a4ff15955a1f5ec14892562e25fff2aacde05215bd6644a75226cc07134fec"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
