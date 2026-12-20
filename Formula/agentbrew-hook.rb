# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.13/agentbrew-hook-1.9.13-aarch64-apple-darwin.tar.gz"
      sha256 "5842e3f7929db139aa2f9b0819daa8117b022d1520013d0e8606d5ebee18a2c7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.13/agentbrew-hook-1.9.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6faf24e84b18061f681b9eea494297668fbc7c1db77cb1adbd763bb7f739085a"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
