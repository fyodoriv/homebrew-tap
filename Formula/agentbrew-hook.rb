# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.13.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.3/agentbrew-hook-1.13.3-aarch64-apple-darwin.tar.gz"
      sha256 "e6c95f29872ce48b499e3892c028629d2d7e6e88bac6fe167821a6849b227b95"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.3/agentbrew-hook-1.13.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "efb3065c9137322c5e51807884facf8aaadee789cec0a7461727e965e70af4b7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
