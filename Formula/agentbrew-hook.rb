# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.1/agentbrew-hook-1.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "a854ba9706a05971fe1dcdf5cad1fd835990986e75f5df03f59a81b56cc8d60b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.1/agentbrew-hook-1.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "157c432e380985a60d576dfbcb7c56a5a763a10158dc633f226ba765d84af45c"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
