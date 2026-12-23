# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.27.0/agentbrew-hook-1.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "879ef286be525db2cc6848c02d3e87922aed479116850a2908b1e6d25db8bc6b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.27.0/agentbrew-hook-1.27.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1b2979beca3986371ce2c38fac0bd43cbc6bf59227ddb28676758acf09b0871"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
