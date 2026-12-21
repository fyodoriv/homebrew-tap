# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.14.0/agentbrew-hook-1.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "f8dd246171aec8ae788034d726538a71057216ec102aae27f08ad534ce4809f3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.14.0/agentbrew-hook-1.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e8b8f7358f40b55ede9fad40f811a551b199b289525583b581b79b1522cba7b"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
