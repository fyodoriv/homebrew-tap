# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.41.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.41.0/agentbrew-hook-1.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e3f63ba6414a3b1fdf4f38344b2f8e09a046388169886550742c4a0818f703e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.41.0/agentbrew-hook-1.41.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d79ecb01692d94c73c3ca8ab08b3e98d3bec6362e5b1396964b7bec2ded86cfd"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
