# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.0/agentbrew-hook-1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "f954bfaf93f01b180e2f7e764e7a22ee891fa1725619636ec576732af57687e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.0/agentbrew-hook-1.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ac9abafdf550bf342a05d50ee1bef8eb850d5b586b1f9142f6aea5aaa6cd0e8c"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
