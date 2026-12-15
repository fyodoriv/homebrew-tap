# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.3.0/agentbrew-hook-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "e4a321b860fa785428de63d94584526490adfcb11c1637647206f18dc0bb6239"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.3.0/agentbrew-hook-1.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec6e8d1d885017a7585d80ebccfe42a9dad253887bfaa088a349ac33c3b682c7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
