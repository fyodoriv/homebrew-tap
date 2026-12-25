# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.40.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.40.0/agentbrew-hook-1.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c80e6eadd5bc5842d23be7884ef46c48d9f9e58a692dc8b01907b612984f011"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.40.0/agentbrew-hook-1.40.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc3dc2594b37aa295d801cebe0d69ee2f44951a6fd5fdf0c699bd2500dbe4707"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
