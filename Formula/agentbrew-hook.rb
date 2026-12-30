# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.3/agentbrew-hook-3.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "a706e66bd6d824bf9e514456d691f5cb17fadcd5f5c5ece0a9e0055d73965689"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.3/agentbrew-hook-3.6.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d47f2de11ee85cc3aa77e3c9e4997be384d4a7c9f3557c6e080e0f29cdd14f2"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
