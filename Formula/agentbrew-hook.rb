# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.5.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.5/agentbrew-hook-1.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "ce9cb30861dffa1dfa2c4ff229f4c0973d0391909a2d6bc91e54fc96c884bcbc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.5/agentbrew-hook-1.5.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b2fcfa794db9f93964f7a3eecea8f43d2c3ba44374fa749b254a1e04fca4805"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
