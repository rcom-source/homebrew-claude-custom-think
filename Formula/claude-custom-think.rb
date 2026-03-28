class ClaudeCustomThink < Formula
  desc "Custom thinking indicators for Claude Code CLI"
  homepage "https://github.com/rcom-source/Claude-Custom-Think"
  url "https://github.com/rcom-source/Claude-Custom-Think/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c8fd437a07fd8e93157689695d1457d52e3ca113770601680e0d5ca2afa7e146"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["src/*"]
    libexec.install "package.json"

    # Create wrapper script
    (bin/"claude-custom-think").write <<~EOS
      #!/bin/bash
      PLUGIN_DIR="#{libexec}"

      # Copy plugin to Claude Code plugins directory
      CLAUDE_PLUGINS="${HOME}/.claude/plugins"
      mkdir -p "${CLAUDE_PLUGINS}/claude-custom-think"
      cp -r "${PLUGIN_DIR}/"* "${CLAUDE_PLUGINS}/claude-custom-think/"

      echo "Claude Custom Think installed!"
      echo "Run /think-style in Claude Code to configure."
    EOS
  end

  def caveats
    <<~EOS
      To activate in Claude Code:
        claude-custom-think

      Then configure with:
        /think-style

      Or install directly in Claude Code:
        /plugin install claude-custom-think
    EOS
  end

  test do
    assert_predicate libexec/"plugin.json", :exist?
    assert_predicate libexec/"data/categories.json", :exist?
  end
end
