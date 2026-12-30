# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.2/agentbrew-hook-3.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "18fdf78d0120a92758d972e73af868e991844ff5ea91b1f2a0cd5934bd1c329d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.2/agentbrew-hook-3.8.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "36f0bb3c8947c84ba6eafc35e685400d5731c00bad17cae829fd38d1aa439c2a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
