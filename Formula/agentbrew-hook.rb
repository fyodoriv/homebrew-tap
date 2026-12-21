# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.16.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.4/agentbrew-hook-1.16.4-aarch64-apple-darwin.tar.gz"
      sha256 "bbffadabd523b07d456374de75599d5eeb123252911f380be985b218d21c3215"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.4/agentbrew-hook-1.16.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "64b16dbae960178ff2ed6610d96ca475adbf81f09a5f0c35dfb36449da2b2808"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
