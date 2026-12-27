# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.1.0/agentbrew-hook-2.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "38879933b00c1b95826036185b00fc21aaaed97b3b4360b7f4a026f56a5b2f0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.1.0/agentbrew-hook-2.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec36c97e88a84ad6f2b186b0d8750fe79f01e6ef0c1fb9d5193eea4aeace1b5b"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
