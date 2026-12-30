# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.6/agentbrew-hook-3.6.6-aarch64-apple-darwin.tar.gz"
      sha256 "ba8e0a96134a4fc568023af555f925ba6b21c9b074ba9b9bbe321ee29ee23e21"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.6/agentbrew-hook-3.6.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0feda16a228ffe22871922050c4ac7f6f12751155476b1984afa1988395e9c48"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
