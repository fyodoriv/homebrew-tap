# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "2.0.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.9/agentbrew-hook-2.0.9-aarch64-apple-darwin.tar.gz"
      sha256 "25f3d3128812be4e206f1706efc4d054419d14f2b78f5119326d7c54866bd3af"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v2.0.9/agentbrew-hook-2.0.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b65490279630d4074ecaa68478174dcce5374df9202e39f932d5cb5d1e95d67c"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
