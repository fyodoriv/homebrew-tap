# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.7.0/agentbrew-hook-1.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "ba595c051d6f79f8bda022272c10ec36db86006395e5b96d477dcfa4db1ee0a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.7.0/agentbrew-hook-1.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f828a521c2d166922a64ed80a4ac6d65874b527f5a47e1b2e60811b87fe0a2e2"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
