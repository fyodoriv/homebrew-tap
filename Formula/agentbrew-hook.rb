# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.5.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.6/agentbrew-hook-1.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "b9054334204d7563eab15efeb48f746a6e81d9d1c5fde5bdc5640125dd76f030"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.6/agentbrew-hook-1.5.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2eb00ba2fa27ee94be070e650e7da9f652098acbfa66e32b75a2b589e398894b"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
