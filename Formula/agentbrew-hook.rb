# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.26.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.4/agentbrew-hook-1.26.4-aarch64-apple-darwin.tar.gz"
      sha256 "751e1b4b55017ab62848006a73025a5c03f55d4d935aee3f0522bd4c916ea699"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.26.4/agentbrew-hook-1.26.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f0eab25fffc722203c2bc4dc5816016b595d87bb9d0d136c6c7a2048a0623de2"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
