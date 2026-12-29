# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.2/agentbrew-hook-3.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "1937055a6d2088b7dbba3274b1dcac412f02fe49a092d3cfa2f0050db3e290d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.2/agentbrew-hook-3.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5a9176f68d2306484f53987134fcdf464b9234f44e0afb56f10c04c525f66a53"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
