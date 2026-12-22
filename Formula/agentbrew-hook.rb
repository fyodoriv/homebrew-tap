# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.24.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.24.4/agentbrew-hook-1.24.4-aarch64-apple-darwin.tar.gz"
      sha256 "8fe3ffbaaf5cab070de788b2798533829187f4f5c25932b5ec7b8d12a6b491e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.24.4/agentbrew-hook-1.24.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6804bcffaaa29a99c56b961caa657e07d5f0b219a7788e7a1f6cd4db6170d692"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
