# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.25.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.25.3/agentbrew-hook-1.25.3-aarch64-apple-darwin.tar.gz"
      sha256 "7107f411f7389d07badf9960b07ec1c6b6780a044327be607ba91e757dda3841"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.25.3/agentbrew-hook-1.25.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fc54fef2435de9b90ed159c5a3b6e18e80c997e48ad3f8768a919101e7faf5cb"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
