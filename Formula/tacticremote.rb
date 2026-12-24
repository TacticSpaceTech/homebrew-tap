class Tacticremote < Formula
  desc "Control AI coding agents from your iPhone or iPad"
  homepage "https://tacticremote.com"
  version "1.18.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-arm64/-/server-darwin-arm64-1.18.1.tgz"
      sha256 "abd619a0b582b176e72601ec818a76639b2b88630365c6be753a79e79d82e575"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-x64/-/server-darwin-x64-1.18.1.tgz"
      sha256 "bd26650a8869281cf88f3b683973a6fcdc36bd1800b83a387b16d1edb82ab836"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-linux-arm64/-/server-linux-arm64-1.18.1.tgz"
      sha256 "f822024d6494abeed9732ba41e52e3b7f34dd9888d93eaf0375449d81cd3faf4"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-linux-x64/-/server-linux-x64-1.18.1.tgz"
      sha256 "3b45e1bb66243f4d8bb9d42788da507b97ca86d8f9bd69e227cf3d2942c1e940"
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
