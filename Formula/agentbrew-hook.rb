# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.25.0/agentbrew-hook-1.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "1edae027647d6b61f58103e91792f56223e336413aab7927915abc13780c6e08"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.25.0/agentbrew-hook-1.25.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1b93cf19c443f89a1da2c0d15436bf53c5b8efbd2f8439324f7e676914dc9481"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
