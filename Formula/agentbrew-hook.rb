# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.47.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.0/agentbrew-hook-1.47.0-aarch64-apple-darwin.tar.gz"
      sha256 "c8897cc470eed6f2b148fc236e29abd1e9aedee8588a8b4c701eb5085e81800a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.0/agentbrew-hook-1.47.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2d9129ee40df9dbe6e60e9d70e3649dc6e304fe66a4c3e079a06e31735e74e22"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
