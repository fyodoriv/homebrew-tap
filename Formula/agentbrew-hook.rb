# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "1.9.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.9/agentbrew-hook-1.9.9-aarch64-apple-darwin.tar.gz"
      sha256 "dee690e3f29044ee325e39d60fc47871bbf448ecd0e7f835c7b81929640f1770"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v1.9.9/agentbrew-hook-1.9.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a118936512ecaef0526f4e825fd12a4e1376837dcf326b39cad11b03f653cff"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
