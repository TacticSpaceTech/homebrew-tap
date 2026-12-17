class Tacticremote < Formula
  desc "Control AI coding agents from your iPhone or iPad"
  homepage "https://tacticremote.com"
  version "1.18.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-arm64/-/server-darwin-arm64-1.18.0.tgz"
      sha256 "d1a0b690e94b97c7d19768c92a6338a71434294bd1fa8d81ae2634c6c9e5c040"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-x64/-/server-darwin-x64-1.18.0.tgz"
      sha256 "1bf9eef8d8bb915a2828cfb08fe032c22ed33a5d764a155f192951f6598a1149"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-linux-arm64/-/server-linux-arm64-1.18.0.tgz"
      sha256 "4f00db6e38308101d4fd5a8ad43bbbf38554620ba87a02874af24389f69757f0"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-linux-x64/-/server-linux-x64-1.18.0.tgz"
      sha256 "d2125e2f7c8aacec45e71fddc743f855b42be85ddc216d2d1a8ed04e0d21d7ea"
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
