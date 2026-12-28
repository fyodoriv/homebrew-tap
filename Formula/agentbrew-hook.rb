# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.2/agentbrew-hook-3.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "ba6c521742d782c3689c1de229e20611c0d938de4c7cc75658ce19cad0266a69"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.1.2/agentbrew-hook-3.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3517202b63e074b16dae1fb352862aea7d83399af33ebe2da4b69906645d8c0e"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
