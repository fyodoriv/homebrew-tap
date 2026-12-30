# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.8/agentbrew-hook-3.6.8-aarch64-apple-darwin.tar.gz"
      sha256 "37971eac9627816e226427086e9ec38213100cc6ffaffef727c38c2a35960616"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.8/agentbrew-hook-3.6.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9ac9989799c616cffd3781cf7ae255f92203b9f91a0c6f59263ec6c716f93c91"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
