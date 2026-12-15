# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.2/agentbrew-hook-1.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "8a904e57d55bc4f22b08da1f23d39d612370b92cbee700981a9ebfd184423e49"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.1.2/agentbrew-hook-1.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "770caaf536b0726d5460f8498091b69a1dd385ecc67a59947744bdf829d86ff2"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
