# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.42.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.42.1/agentbrew-hook-1.42.1-aarch64-apple-darwin.tar.gz"
      sha256 "d9113851951ce41d51cc90b55f784fcd79e9d0f3545519610bd3c20bec860d54"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.42.1/agentbrew-hook-1.42.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "22f0dbf5d8d28d14b7b10721d18277481837c756c8de05243839fd0b2c6d84c7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
