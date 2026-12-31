# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.4/agentbrew-hook-3.8.4-aarch64-apple-darwin.tar.gz"
      sha256 "263c1b14da859af8ec7d57b6eb2722dff6117a6dcb88d9fcff12f68b5bfd9562"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.4/agentbrew-hook-3.8.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "efa57ded65e1cfd94443f36c96c8861d974a1e1822b1a5efdaf13a0be643b8b9"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
