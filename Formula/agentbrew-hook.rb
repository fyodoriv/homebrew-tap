# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.0/agentbrew-hook-1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "5829fa5772dc092573f525b37716cb44b7145e3c4ad8888fba61ee8429710d59"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.5.0/agentbrew-hook-1.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7eebd31cd8016ecbc5205962357cc6f8677056c0e974f1c84016ea04838eedab"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
