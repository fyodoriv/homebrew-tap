# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.0.0/agentbrew-hook-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "43e7e93d4c50b4afc64ba38c96f9ab5a3ac121224d78f8fa0b9dd9adb259c7a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.0.0/agentbrew-hook-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "15811eda03fa10b3e74ef46e6ea01f6f7a71cde8888cebaff2e3c78e37c4c1a5"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
