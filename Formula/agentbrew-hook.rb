# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.1/agentbrew-hook-3.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "56b47a6ecf33a158156d62483207c17890950667efbb1d1acdac0db57fcf15b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.1/agentbrew-hook-3.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6e230b413348fff0213dc392c2fc143d6ce8246be5a0bf6f971d5b513369f6c5"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
