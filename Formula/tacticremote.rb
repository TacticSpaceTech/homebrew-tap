class Tacticremote < Formula
  desc "Control AI coding agents from your iPhone or iPad"
  homepage "https://tacticremote.com"
  version "1.16.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-arm64/-/server-darwin-arm64-1.16.0.tgz"
      sha256 "96dd79c9e00036096ea5cb9d2ca6d5bb617227f329019c1ac1aa9ec5d779356a"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-x64/-/server-darwin-x64-1.16.0.tgz"
      sha256 "62a7d30354d3dfdc326f466cbcb49dff555ddbb73d6636def8afe33b2b8979e9"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-linux-arm64/-/server-linux-arm64-1.16.0.tgz"
      sha256 "a201c4fc148bbf53bfc234a1774119bbacbd5417ebe6ff8e2b09f64aed0144df"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-linux-x64/-/server-linux-x64-1.16.0.tgz"
      sha256 "5a4212bcc703be3f6c9a16bd683dccc6b39b9ad93b67196ea66e0d0cebbc45d9"
    end
  end

  depends_on "tmux"

  def install
    bin.install "bin/tacticremote-server" => "tacticremote"
    prefix.install "LICENSE"
  end

  def caveats
    <<~EOS
      Install a supported agent CLI and complete its sign-in on this computer.
      Run tacticremote, then follow the pairing prompts in the iPhone or iPad app.
      Tactic Remote is proprietary software; see the installed LICENSE.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("\"#{bin}/tacticremote\" --version").strip
  end
end
