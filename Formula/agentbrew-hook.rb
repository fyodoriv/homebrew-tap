# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.16.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.5/agentbrew-hook-1.16.5-aarch64-apple-darwin.tar.gz"
      sha256 "8765ea589bf7b049c3b2b1506d25091624cfe551be7fe6ff0f74b3e6456a71f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.5/agentbrew-hook-1.16.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "364289bd7d97bd8f993c12ea1ef25f26fc7f59ae5a123eb4a62dfbbfea6448a9"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
