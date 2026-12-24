# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.35.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.35.1/agentbrew-hook-1.35.1-aarch64-apple-darwin.tar.gz"
      sha256 "613a07b93111ef3d02f561911bfb86ca7f454d322b45c033ce84e7c47592d5a2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.35.1/agentbrew-hook-1.35.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "865acf901d21f2c49b072f966063fc31a89fb6333b5ca2127622ffdc80cd86b9"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
