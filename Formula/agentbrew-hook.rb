# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.9/agentbrew-hook-3.6.9-aarch64-apple-darwin.tar.gz"
      sha256 "266ab608d7464d7a8849486a0a5ce9fdc758c9a9489a274a958b3c41cd7ab4c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.9/agentbrew-hook-3.6.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33e27f889ed09263d9ec32cfed3ec706af8cb5ef86e98a78d36222e19963a27b"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
