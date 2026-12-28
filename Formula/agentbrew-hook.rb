# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.5.0/agentbrew-hook-2.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "c8465482cb4311b93117873452adfee02199cd671764c8547599a53c110b5838"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.5.0/agentbrew-hook-2.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7377e561590c0684a2a695cd6b462e2cec10439f2b7207ddeb2618bc9bfd8d4f"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
