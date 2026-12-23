# Written by agentbrew's release-on-need workflow. Do not edit by hand.
class Agentbrew < Formula
  desc "Sync skills, MCP servers, rules and commands across AI coding agents"
  homepage "https://github.com/fyodoriv/agentbrew"
  url "https://github.com/fyodoriv/agentbrew/releases/download/v1.29.2/agentbrew-1.29.2.tgz"
  sha256 "251ae82ce314ce3f3810e3cf7319477264cdc53dc2bf1ae4e12d7a6ad6bc9589"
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
