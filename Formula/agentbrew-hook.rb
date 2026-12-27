# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.5/agentbrew-hook-2.0.5-aarch64-apple-darwin.tar.gz"
      sha256 "3432088bc2afdebdd3eff02d597994c522f65d8bd42b1bf35b8fcaafecb4be78"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.5/agentbrew-hook-2.0.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e996024932201b579df32b70470141937c538b4da9878830ca5fbabceeb3e488"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
