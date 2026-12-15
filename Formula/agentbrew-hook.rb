# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.4.0/agentbrew-hook-1.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "54f18031bb64c4c73fbc29169c09ed4f2e4331e98820c57f83aa6515adc297b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.4.0/agentbrew-hook-1.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f7cfeefe1bf83b23d3228f0b8df51040d5894d27dabd0bfecce15473ab21472"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
