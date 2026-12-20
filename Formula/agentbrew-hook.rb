# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.0/agentbrew-hook-1.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "7533df2beea25d02e3e6c6e4f662f434b63cac54bf0378b291e47995dd8c2aaf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.10.0/agentbrew-hook-1.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "31041c785f885a51728356c2668aea3267a77c7c13772995591c3126161a5704"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
