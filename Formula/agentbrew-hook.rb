# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.1/agentbrew-hook-1.16.1-aarch64-apple-darwin.tar.gz"
      sha256 "a3df362fbc5f157f150d211f915c5210543e9e9e46ea0514217427565cb7c260"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.1/agentbrew-hook-1.16.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb44ab98d2bb50e07b277ca8bec6816bd41e2579b1a9561d216356c109b4c169"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
