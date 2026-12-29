# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.3/agentbrew-hook-3.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "648908d3c103e8f6ce0bee62b0139f5cd4ce96dac2103855a6be4fea0bd51d81"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.3/agentbrew-hook-3.3.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3acb67cac3943f43ce7093b14561ef21fdc60d3cac8595f99051fd31922bb984"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
