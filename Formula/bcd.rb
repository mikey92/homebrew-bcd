class Bcd < Formula
  desc "CLI connection helper for BCD: Remote Computer Control MCP server"
  homepage "https://bcd.snack-wrap.com"
  url "https://github.com/mikey92/bcd-mcp/archive/refs/tags/v0.7.3.tar.gz"
  sha256 "b2b82d2fe4d55c0e9073494aa7aa3db67cc5973854702bce4d09f3bf388da84d"
  version "0.7.3"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin/bcd-mcp.mjs", "package.json"
    (bin/"bcd-mcp").write_env_script libexec/"bcd-mcp.mjs", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  def caveats
    <<~EOS
      To pair this Mac with your BCD account (0 open ports, starts read-only):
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
