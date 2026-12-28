# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.5.2/agentbrew-hook-2.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "38f8ac0416f46d88c90500205f03d8a06482aebbf49c2b7c2ca8b87d9b8cb094"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.5.2/agentbrew-hook-2.5.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c145289bacaadf7d0748dbcc601d81f1aea0da8c1f00b03a2700c7852116598f"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
