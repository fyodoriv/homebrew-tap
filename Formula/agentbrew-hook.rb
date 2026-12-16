# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.8.0/agentbrew-hook-1.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "058eddbaf2304ab01302b44a2c899be7bbed0757cfe145a7eefc74759fb69a9c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.8.0/agentbrew-hook-1.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f63fcf638f2fcc569062b2a39026f89f9040bb50b18a481f2f72086baa6bc85"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
