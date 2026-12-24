# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.35.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.35.0/agentbrew-hook-1.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "217211e791a8809b21973a7bb1ddcbc559b32244d7bbe7d1217e34fdbeb7a289"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.35.0/agentbrew-hook-1.35.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3184f8e0e5f4242d46daacea6c2b3aafb40641cd63e13185a48c10ffbe41cb7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
