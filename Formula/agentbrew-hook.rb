# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.0/agentbrew-hook-3.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "f73045efbc69f9ff74386c0024ba5f244153612943e8c397852256da46cda2f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.0/agentbrew-hook-3.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "26baa914f4eb2880ad5a191e2402796b0dbd618e9b4f80e6f60037c5cd3478a6"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
