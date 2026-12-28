# Written by agentbrew's release-on-need workflow. Do not edit by hand.
class Agentbrew < Formula
  desc "Sync skills, MCP servers, rules and commands across AI coding agents"
  homepage "https://github.com/fyodoriv/agentbrew"
  url "https://github.com/fyodoriv/agentbrew/releases/download/v3.0.1/agentbrew-3.0.1.tgz"
  sha256 "838a9e22795ef9a44ea9ecb2243ef96648796871c3181fdd7f11b6bbda4a436c"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentbrew --version").strip
  end
end
