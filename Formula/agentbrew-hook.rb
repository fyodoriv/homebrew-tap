# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.2/agentbrew-hook-3.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "b2c323b35b09c7554f124b0ab377313713aae53bfed87556192a65b39a8c1533"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.2/agentbrew-hook-3.9.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bbb5b5d4332a1f666c825e33e8b4cd52df9540d2f9afbe61379c37d6e09a9cb0"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
