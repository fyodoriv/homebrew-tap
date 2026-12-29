# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.5/agentbrew-hook-3.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "604f22c92b41046d0bda880645e1b3f39c5c35620192fd26786b11c7df0d34f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.5/agentbrew-hook-3.4.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f139db67e928f6338f2c0136f56665557691d371ec10ec48e1a360b7ba7b384"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
