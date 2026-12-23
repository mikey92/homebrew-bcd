class Bcd < Formula
  desc "CLI connection helper for BCD: Remote Computer Control MCP server"
  homepage "https://usebcd.com"
  url "https://github.com/mikey92/bcd-mcp/archive/refs/tags/v0.7.4.tar.gz"
  sha256 "81bceee1adc2a6bd1b9f4e0161aa1ba8d6ba3e906361185994d95aadbce799a6"
  version "0.7.4"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin/bcd-mcp.mjs", "package.json"
    (bin/"bcd-mcp").write_env_script libexec/"bcd-mcp.mjs", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  def caveats
    <<~EOS
      Learn more at https://usebcd.com

      To pair this Mac or Linux machine with your BCD account (0 open ports, starts read-only):
        curl -fsSL https://bcd.snack-wrap.com | bash

      To connect ChatGPT, Cursor, VS Code, Codex, or Gemini:
        bcd-mcp --help
    EOS
  end

  test do
    output = shell_output("#{bin}/bcd-mcp config")
    assert_match "https://bcd.snack-wrap.com/mcp", output
  end
end
