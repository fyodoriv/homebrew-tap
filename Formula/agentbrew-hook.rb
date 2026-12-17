# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.2/agentbrew-hook-1.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "a6697174d72e2f36d9d5a5d9e1c22b3ff07dcf25a836d4c6125432ce3d5a95f4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.2/agentbrew-hook-1.9.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "745571c968020af60a3190308dd0563128a48d6802d49e7a56429acdef3f423d"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
