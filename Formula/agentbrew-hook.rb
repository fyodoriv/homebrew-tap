# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.6.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.13/agentbrew-hook-3.6.13-aarch64-apple-darwin.tar.gz"
      sha256 "ed52853fd0ffd039dbdd68267328bf214eecdeafa69501634959ca2268ad2d2d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.6.13/agentbrew-hook-3.6.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6993f72942a08e2b215ba0e52abac26f37561fa87f252e002721c29160f70f2f"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
