# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.4/agentbrew-hook-3.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "22bd4431d3b55578c4a2f32b9d7d226ee429ffbb205a095d6266fb52310e2519"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.4/agentbrew-hook-3.3.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e0d41021b9b6f5e22e819728c6106a34c7d198e6c6ef32f7918f125dd6b3d0c"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
