# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.4.0/agentbrew-hook-2.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "e2b43ab4703b1df1cb142670933aa8b75aeee26c45a1b2b0402126030fc6365a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.4.0/agentbrew-hook-2.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe274413f5c17cd7cfb567730918ad5c53db97d668a0fce84d54a5ff1d5a8468"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
