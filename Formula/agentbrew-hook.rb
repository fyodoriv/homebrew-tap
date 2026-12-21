# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.13.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.2/agentbrew-hook-1.13.2-aarch64-apple-darwin.tar.gz"
      sha256 "788ffd2bc6322cd5addbceff887b4369c81453d99af11d2d477acfc91a5dd57e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.2/agentbrew-hook-1.13.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1cd14df6c6550b6b047cccc7e8759dc15b52ccf9c150bd99d57e9db24c70a3b9"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
