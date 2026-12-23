class McpWarden < Formula
  desc "Stdio proxy that sanitizes untrusted MCP server output before an agent reads it"
  homepage "https://github.com/AncientiCe/mcp-warden"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/AncientiCe/mcp-warden/releases/download/v0.4.4/mcp-warden-0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "da2cbb5bbd079ee506dc14700432ffcdaf3ece1f85cf21af96489d52f020b51b"
    end

    on_intel do
      url "https://github.com/AncientiCe/mcp-warden/releases/download/v0.4.4/mcp-warden-0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "e359b8161cab9178db097d82d575213e8f1c0fde8c77c3c8820de43a76d343a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AncientiCe/mcp-warden/releases/download/v0.4.4/mcp-warden-0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eebf3228b52eb9b9a7e550ea081247b979241e937c99755522fdd1822e0039e3"
    end

    on_intel do
      url "https://github.com/AncientiCe/mcp-warden/releases/download/v0.4.4/mcp-warden-0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "456754a91a71cee25b946372b5a36f928be1161954d125fe596b10fe6a855620"
    end
  end

  def install
    # Homebrew auto-extracts and may strip a single top-level directory.
    if File.exist?("mcp-warden")
      bin.install "mcp-warden"
    else
      cd Dir["mcp-warden-*"].first do
        bin.install "mcp-warden"
      end
    end
  end

  def caveats
    <<~EOS
      Wrap the stdio servers in an MCP client configuration (a backup is written first):
        mcp-warden wrap <path/to/mcp-config.json>

      Or wrap a single server by hand:
        mcp-warden --server-id github -- github-mcp-server stdio

      Restart the MCP client afterwards. For more information:
        https://github.com/AncientiCe/mcp-warden
    EOS
  end

  test do
    assert_match "mcp-warden #{version}", shell_output("#{bin}/mcp-warden --version")
    assert_equal "plain text\n", pipe_output("#{bin}/mcp-warden scan", "plain text\n")
  end
end
