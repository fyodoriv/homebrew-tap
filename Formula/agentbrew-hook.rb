# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.30.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.30.3/agentbrew-hook-1.30.3-aarch64-apple-darwin.tar.gz"
      sha256 "ce9e7db0cf239e9ada9a726d16001dfc66457958a9d1c218a395f0f6aa28900e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.30.3/agentbrew-hook-1.30.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6119eff9ab25a5641412b28a3e5f7ab8cddb7e4cfb156ba0ddf18c7e1ddcf917"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
