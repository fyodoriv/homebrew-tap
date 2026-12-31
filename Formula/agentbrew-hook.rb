# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.8/agentbrew-hook-3.8.8-aarch64-apple-darwin.tar.gz"
      sha256 "febe10f5d3ea5ba0b399613dea03059cac04b5904b470b8fc410e6a88af24151"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.8/agentbrew-hook-3.8.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6fbd157e1049b486082b90ab14599a089648fd554227188787baffb478fc8e9b"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
