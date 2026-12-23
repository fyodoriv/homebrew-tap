# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.29.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.29.3/agentbrew-hook-1.29.3-aarch64-apple-darwin.tar.gz"
      sha256 "d619402a6ea7ecbb52dd613fe247afe1c8c869b1472de417857f08f28f019f31"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.29.3/agentbrew-hook-1.29.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d0fdeb3bbebc5a5de35432914b989fcdeffcb5627078c7cdaa8914618d134400"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
