# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.0/agentbrew-hook-1.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "0b001e3e918fb891312b8bce109c60a92e34000c193a9aa61475bf3eecdc31b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.16.0/agentbrew-hook-1.16.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e85f5c6923b83b490486fb1a87f236a9e7b048dccff9dc85a0241a36baaf0ffc"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
