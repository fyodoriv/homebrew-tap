# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.5.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.8/agentbrew-hook-1.5.8-aarch64-apple-darwin.tar.gz"
      sha256 "0c41c12e338d30f04f9f4b7f0f4f63f9dba4a75ba2956ea66bffa592de144955"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.8/agentbrew-hook-1.5.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7928ebeb90f18162fda19de9a363f902d31aa620ef3d1f56cd8c1e31abbc11c4"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
