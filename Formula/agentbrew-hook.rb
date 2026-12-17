# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.4/agentbrew-hook-1.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "f37c51e9bf4fe8a9d97c6710bb14c76a8ca6b4a1c6aa4d13301e40c7e810115a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.4/agentbrew-hook-1.9.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7fd6995791192cc36a2c2b3898c2798512ea4af9447f3cb288a39c3bdbfe155"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
