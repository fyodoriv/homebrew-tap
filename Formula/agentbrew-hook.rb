# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.1/agentbrew-hook-1.13.1-aarch64-apple-darwin.tar.gz"
      sha256 "4498f62403f07cd44b0c85050f54be6d15d0e817e61da091bf31becb7c83ea6b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.1/agentbrew-hook-1.13.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4b434096b6272beb6c6e45942f6b8e44baa08c8126ac6bd39b2d59f0fea6b0e"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
