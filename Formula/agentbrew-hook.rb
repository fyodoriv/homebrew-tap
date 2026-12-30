# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.5/agentbrew-hook-3.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "0b1997e9b3549d66fd374a82dc6159cd1ab0520df9a52f113154daa8f271a436"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.5/agentbrew-hook-3.6.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "52cc2f51ed5dce4ee8a3831f9b4adf0a16621b9c45f185c7e7b6d94d285efde0"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
