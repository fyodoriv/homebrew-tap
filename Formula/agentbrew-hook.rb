# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.47.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.5/agentbrew-hook-1.47.5-aarch64-apple-darwin.tar.gz"
      sha256 "c93fd350a8c2b4943d647b3983e5500bd9fe6ddf870e819d68fcd64f5506acd6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.5/agentbrew-hook-1.47.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bed0aeb38050b766a107cf68232fe6a785fcf5137b55bc319051f540536bfb54"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
