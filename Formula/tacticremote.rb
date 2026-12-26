class Tacticremote < Formula
  desc "Control AI coding agents from your iPhone or iPad"
  homepage "https://tacticremote.com"
  version "1.18.2"
  license :cannot_represent
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-arm64/-/server-darwin-arm64-1.18.2.tgz"
      sha256 "22a2591b82eee93cc593488af0502f17f721e185481674fa7e8f3f167041d58a"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-x64/-/server-darwin-x64-1.18.2.tgz"
      sha256 "0863b0554f316e275cba767a35f2cf573b81297d24bf770ef3285e485d048340"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-linux-arm64/-/server-linux-arm64-1.18.2.tgz"
      sha256 "c38226cf2185498c9bf840c33261518662d68873430dcd2703120c9cf5e84b64"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-linux-x64/-/server-linux-x64-1.18.2.tgz"
      sha256 "a2d515c7442cd6b050c8a3670e465aed78bac233b123bab67fd98c2bf1d433d4"
    end
  end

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
