# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.2/agentbrew-hook-1.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "96cbe9fd272a7c97b9ce5248dca9222dc81a273aa84d839f5abeff509694d9f4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.2/agentbrew-hook-1.5.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7a654227a625b06bb1fa09d55e0b060f612913ecfd5ccf41b2bd6f4f85d895b"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
