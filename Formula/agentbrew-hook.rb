# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.6/agentbrew-hook-3.8.6-aarch64-apple-darwin.tar.gz"
      sha256 "0652f7dd3a5d3da9005230a474ce68293b8300c95f9d92e20440ccb6210c7daa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.6/agentbrew-hook-3.8.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c77340c8899fed9803cbd54d72fc81ca47aca7d7bb3f7721b391c912e6e73fda"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
