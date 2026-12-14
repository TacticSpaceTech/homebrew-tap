class Tacticremote < Formula
  desc "Control AI coding agents from your iPhone or iPad"
  homepage "https://tacticremote.com"
  version "1.17.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-arm64/-/server-darwin-arm64-1.17.0.tgz"
      sha256 "2fdcf4213a61dc601e25b80639b4c082ec50e95ccdc7240e1d6f44b613a4146c"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-x64/-/server-darwin-x64-1.17.0.tgz"
      sha256 "8959d44c1b4b2d2531b105b8b276b45b4d177fefa09606e7160e50c66df47bd5"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-linux-arm64/-/server-linux-arm64-1.17.0.tgz"
      sha256 "c0d2f48eaad282d22435bce19ff8dbb51c54c08bddd7a63cf3943f3e8a3f6110"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-linux-x64/-/server-linux-x64-1.17.0.tgz"
      sha256 "0b7b64207a84d827648459147806493a08c9de03b494849118b0c0417afc603c"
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
