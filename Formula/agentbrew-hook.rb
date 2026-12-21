# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.17.0/agentbrew-hook-1.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "963ce547ec82d1a90ffa7d96bbd5626f53ab1ecc44452f5742b8c10094f6c50e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.17.0/agentbrew-hook-1.17.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b3ece56c3262ccbf121540e2b06ce10285dc39684ad41a7b18063aeec79ce06"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
