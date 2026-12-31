# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.10/agentbrew-hook-3.8.10-aarch64-apple-darwin.tar.gz"
      sha256 "bcfb80cd5faf2fa143794ddafabcedf1f22abbe10294afae4a17620b291fe4ef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.10/agentbrew-hook-3.8.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc297c77159e7991500c2a59efcf4a8f67f06a67807591a0461f5b4d87f0bfef"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
