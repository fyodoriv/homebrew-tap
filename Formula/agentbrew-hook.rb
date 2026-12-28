# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.4/agentbrew-hook-3.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "d1dca1927dc692e2c3c53b69799c47503c94967b57c7f60a55860207803808f4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.4/agentbrew-hook-3.1.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c2c7fc5251f39873af5aa41f5138c14aed73cd48bc9f02603cd3bae24644e507"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
