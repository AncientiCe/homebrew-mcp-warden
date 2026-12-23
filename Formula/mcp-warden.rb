class McpWarden < Formula
  desc "Stdio proxy that sanitizes untrusted MCP server output before an agent reads it"
  homepage "https://github.com/AncientiCe/mcp-warden"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/AncientiCe/mcp-warden/releases/download/v0.4.3/mcp-warden-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "ce7195a5980ee726e78482ca99acd2c6fee324689454b3ba065a9ae6fb02298c"
    end

    on_intel do
      url "https://github.com/AncientiCe/mcp-warden/releases/download/v0.4.3/mcp-warden-0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "94703a244370a77fb2fdd2294412a20a0c150111c09a421e9186e041cc4a3cfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AncientiCe/mcp-warden/releases/download/v0.4.3/mcp-warden-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "53ebc9aae06c4f65514e4ced77405a969e7c63ed422732c540a9a0c1cc830140"
    end

    on_intel do
      url "https://github.com/AncientiCe/mcp-warden/releases/download/v0.4.3/mcp-warden-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04a38d0dcac63818d30f555f2c78873e0cf4502b9191189969e8de256f42e07a"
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
