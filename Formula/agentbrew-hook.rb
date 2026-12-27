# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.3/agentbrew-hook-2.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "fc1528150c7ad0cd91e7f4183c176bee8b8368a5a013daf54aa7ba381518473d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.3/agentbrew-hook-2.0.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6254b5103fdd298d314920b62c9152e8c829f282f867eb24106e3fcbd67119ea"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
