# Written by agentbrew's release job. Do not edit by hand.
class AgentbrewHook < Formula
  desc "Native entry point that runs agentbrew's agent hooks"
  homepage "https://github.com/fyodoriv/agentbrew"
  version "3.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.6/agentbrew-hook-3.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "0924da080b0f4ceda939a2a54be572fde46459ea285b44fd03b48df9a68cf34c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/fyodoriv/agentbrew/releases/download/v3.3.6/agentbrew-hook-3.3.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f8cb7be96afd8572504a599270455e4581e51fbefb3f627fb7f09b12830871d5"
    end
  end

  def install
    bin.install "agentbrew-hook"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew-hook --version").strip
  end
end
