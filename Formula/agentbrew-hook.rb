# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.4/agentbrew-hook-3.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "fdbb5b279bc7df6793fcc4209a3932220f2145ba078800656c21e362146cf9ef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.4.4/agentbrew-hook-3.4.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "272e74601d2ae7797a1c2563b41368024a463465805e4dcac1bd42f02a17f0fe"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
