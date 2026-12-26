# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.47.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.4/agentbrew-hook-1.47.4-aarch64-apple-darwin.tar.gz"
      sha256 "d89ba4039aa63d5dd05403a5ff26842c9d14eb5785181ba1c8323fa453377148"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.47.4/agentbrew-hook-1.47.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d9971c802bba0528c5bfa4d4b0c168c2b2e4f6081a45b0487a93f20571b4ea9d"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
