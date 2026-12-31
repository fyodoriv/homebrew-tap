# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.8.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.11/agentbrew-hook-3.8.11-aarch64-apple-darwin.tar.gz"
      sha256 "5845f783640d4a786d07e95eee1b8d9de59dacc4b054b66c1c511f7453cafb4c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.8.11/agentbrew-hook-3.8.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3edfa4bbad1e2094b781665a5ebec3ce92e84224cb116494a3951498d253bc11"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
