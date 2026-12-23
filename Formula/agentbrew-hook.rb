# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.28.0/agentbrew-hook-1.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "6a15889358f4d0a45cc82fb5672874635255b2b0c4467350f06ea429db0bbe88"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.28.0/agentbrew-hook-1.28.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e11885f5f0c138f604ac82631ea173d8d0953e7ab0454b5448ac50287cd5c58"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
