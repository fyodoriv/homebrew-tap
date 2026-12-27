# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.4/agentbrew-hook-2.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "2a2a165248116e9b11cae8d35655f94ccddf83dd5850fbef077c8d4643bef228"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.2.4/agentbrew-hook-2.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b1c4595c8a67eaca768e70914497b436e434c05ace019e34779e6d9ce6944ef"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
