# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.4/agentbrew-hook-1.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "5660afda08198b88fe949425668ee61d7057925ff45a589ca60a3d9ce701b3de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.4/agentbrew-hook-1.5.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dbf64f8054c591d9bf24e69c0b168d213e38a6b44bb7fe7c7d9dbb03bce99a42"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
