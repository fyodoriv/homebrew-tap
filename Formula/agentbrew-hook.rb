# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.11/agentbrew-hook-1.9.11-aarch64-apple-darwin.tar.gz"
      sha256 "3a364b6e2d2cb2ebf403895585d64a0e2f0e5ee186227e07c227ab1e2ba7e9ea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.11/agentbrew-hook-1.9.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6f53243679fe5a7935d2a323e5c4f3858d7544df665326391582cb44efeaf970"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
