# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.0/agentbrew-hook-1.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "1aa2fc28b75edc11ecce2d66073228f65d2dc44bef4b33b733a693c9f97c0efb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.13.0/agentbrew-hook-1.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d25ae66e26aa18bf46dc76900649690a054497dfc95eb4b749d482da832754d7"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
