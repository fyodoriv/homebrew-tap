# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.43.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.43.2/agentbrew-hook-1.43.2-aarch64-apple-darwin.tar.gz"
      sha256 "7a1d7aa4f5b59237752e02b112e575b4601c1e8b0955832e6ba5d6f5822b37b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.43.2/agentbrew-hook-1.43.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6d4e4fa020c190462f948a006cc3eb1b3dad281589d71c77a669d248de43ee2a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
