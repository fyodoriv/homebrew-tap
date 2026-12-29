# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.5.0/agentbrew-hook-3.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "152495dce30322164cea73ca6171356057b039cec98dab27025be4d952b7591c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.5.0/agentbrew-hook-3.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "32b081432cccf031b6884bafe8b0471c6150b513cc9662d2b4b05c97e51ea67d"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
