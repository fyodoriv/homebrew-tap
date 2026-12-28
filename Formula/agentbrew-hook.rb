# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.5.1/agentbrew-hook-2.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "da8106938ad3849778dc6802758f3e020951ea775f07496290efe1a21e6ef358"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.5.1/agentbrew-hook-2.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a7d6eb67d0bded195a448c46244bd8761e1e8234ea6ed3c9401303023d5565a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
