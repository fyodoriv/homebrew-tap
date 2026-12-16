# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.6.0/agentbrew-hook-1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "48e3520e5c83fe6451da9a2ddb93a58328d7b7a2722a05ea63e0cee4f72e2d2a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.6.0/agentbrew-hook-1.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c491257829099056dcd61c5e7c51237f0a6b5cfc775bf90a5f11ae766fe4496"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
