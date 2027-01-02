# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.9.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.4/agentbrew-hook-3.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "1a915028a75a896718a0d7c1b9bea92073963bd35ee4eba2e402b951c78f4eb0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.4/agentbrew-hook-3.9.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "567475dce8d059a5b96a1eb26d7efdab0d262edd4a1d13c472d9d5cb760468f9"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
