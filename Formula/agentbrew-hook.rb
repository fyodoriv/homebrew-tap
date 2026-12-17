# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.3/agentbrew-hook-1.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "f488e41b0f01da2df2a6828407b48fd3ca3de3eb53b1e8ae3aac867e8a97bafa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.3/agentbrew-hook-1.9.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5b2ba6c2c30d531755f1ef979f6cfb8aadf9163704f2a00fd172c085585323c3"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
