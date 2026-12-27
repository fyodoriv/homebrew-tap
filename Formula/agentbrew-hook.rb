# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.2/agentbrew-hook-2.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "c7cef42d6cd2e8ee926b926acce3e82217798fc479d0fd81a80bfa3519f6c0d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.2/agentbrew-hook-2.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44517a2a9862b8d07856aa31437ca3acc0a2b3ec5d6b5c83227732b694988d07"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
