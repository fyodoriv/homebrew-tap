# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.34.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.34.0/agentbrew-hook-1.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "3a841e456fa2fffd559623b3bcb5d5e758f0bc3d95adf679cbe191099163ce50"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.34.0/agentbrew-hook-1.34.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d1c60bd36fd45c02a9898c860bb1b19c75d825cae699c9faf3e9d4fac784bc6a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
