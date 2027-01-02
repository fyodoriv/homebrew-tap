# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.9.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.5/agentbrew-hook-3.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "570001f126d6e0a1dbe9f9ef3458926476e259681b03e8857d81220b886f2912"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.9.5/agentbrew-hook-3.9.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0bba6952b39b2c202590957fc853f4f985e24785ac68097497f2d74ed1ed4cdd"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
