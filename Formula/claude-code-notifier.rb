class ClaudeCodeNotifier < Formula
  desc "macOS desktop notifications for Claude Code agent stops"
  homepage "https://github.com/nasrat-v/claude-code-notifier"
  url "https://github.com/nasrat-v/claude-code-notifier/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "103859db85ae555b74d234e9c69775339c36d40d6a3da779be101885240f2439"
  license "MIT"
  version "0.1.0"

  depends_on "jq"
  depends_on "terminal-notifier"
  depends_on :macos

  def install
    libexec.install "hooks"
    libexec.install "setup.sh"
    libexec.install "settings.snippet.json"
    (bin/"claude-code-notifier-setup").write <<~SH
      #!/bin/bash
      exec "#{libexec}/setup.sh" "$@"
    SH
    chmod 0755, bin/"claude-code-notifier-setup"
  end

  def caveats
    <<~EOS
      Run the installer to copy hooks into ~/.claude/hooks/ and optionally swap
      terminal-notifier's bundled icon with Claude.app's:

        claude-code-notifier-setup

      Then merge the snippet into your Claude Code settings:

        #{libexec}/settings.snippet.json -> ~/.claude/settings.json

      Grant notification permission the first time (System Settings >
      Notifications > terminal-notifier).
    EOS
  end

  test do
    system "bash", "-n", "#{libexec}/hooks/stop-notify.sh"
    system "bash", "-n", "#{libexec}/hooks/turn-start.sh"
    system "bash", "-n", "#{libexec}/hooks/focus-iterm.sh"
    system "bash", "-n", "#{libexec}/hooks/focus-terminal.sh"
    system "bash", "-n", "#{libexec}/setup.sh"
  end
end
