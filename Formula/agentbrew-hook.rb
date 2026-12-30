# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.11/agentbrew-hook-3.6.11-aarch64-apple-darwin.tar.gz"
      sha256 "402e5108efba115f32afdbe6c699e2ddf6bcd7547f0beaf909c8d4652583dd0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.11/agentbrew-hook-3.6.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1d395874952ecf37befe183609041959641d5211eb9076cc4cf57defb572045a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
