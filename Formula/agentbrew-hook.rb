# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.15.0/agentbrew-hook-1.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "5b7d0fe028a1ac67e89d4f821bc262d9be44c5b5a25e703b2d455cb3d0a01c29"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.15.0/agentbrew-hook-1.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "921cfcae82e9f19cb136c95783f4cde48d4f05eb267e35d6536a8b4a7cdceecd"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
