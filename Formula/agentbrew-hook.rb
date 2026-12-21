# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.16.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.7/agentbrew-hook-1.16.7-aarch64-apple-darwin.tar.gz"
      sha256 "02483d7c96c89bc15abf585a374dbf8d9064bc4037bd4044a9bdd30ffec33634"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.7/agentbrew-hook-1.16.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e7b234607d1b27f537990bebffdb741bafa61a4a22ffb87f48baac7d5f2d50a6"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
