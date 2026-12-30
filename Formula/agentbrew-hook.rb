# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.0/agentbrew-hook-3.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "efedece222c4a5bde39726638a51c14dda9d5400ba8c8d2a04e94b877cd58ecb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.0/agentbrew-hook-3.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3c5a00e0cb4c9263df1647a9747d7d701fa17210f763b03a8780e620efd56fc2"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
