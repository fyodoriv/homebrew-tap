# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.43.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.43.3/agentbrew-hook-1.43.3-aarch64-apple-darwin.tar.gz"
      sha256 "2838c77b289899bf71ff1d8bbc9edd80d05c1fda42e61fa2a73b05b76d2a38e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.43.3/agentbrew-hook-1.43.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8c5a395888bc1663cd0dd67dc5dc2a98cf0c58bb29d03f8be83aa84a1ba1e83"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
