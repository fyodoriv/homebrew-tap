# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.1/agentbrew-hook-2.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "ffc4f8fe9e3345eab61335f36466845d0d43e0e8520fa6585773d1b6a683be9d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.1/agentbrew-hook-2.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4555a8c5e5246595c1a6bd05ae482b2f58d68770b1073058729cec3c26b5d363"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
