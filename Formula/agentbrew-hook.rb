# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.22.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.22.3/agentbrew-hook-1.22.3-aarch64-apple-darwin.tar.gz"
      sha256 "d28780c1ddd6e2b5cfc0490e34d686ce067b30977046c329fff923a1e2260f0a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.22.3/agentbrew-hook-1.22.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5309bf51ab0ef5a9cfca27ae3b46e13c18a759730734301b6d6e403d60835464"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
