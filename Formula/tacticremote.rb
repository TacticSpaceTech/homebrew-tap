class Tacticremote < Formula
  desc "Control AI coding agents from your iPhone or iPad"
  homepage "https://tacticremote.com"
  version "1.18.3"
  license :cannot_represent
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-arm64/-/server-darwin-arm64-1.18.3.tgz"
      sha256 "92bb8e983988f31e7b4702ccaf6b6fc03bb16085c12e4dc8fd5bc3ff740672fa"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-darwin-x64/-/server-darwin-x64-1.18.3.tgz"
      sha256 "9d63fb939ea84c416aec0635aa6d2ccd577451e30cdcde6dae90909799cf8595"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@tacticremote/server-linux-arm64/-/server-linux-arm64-1.18.3.tgz"
      sha256 "30988bc4b7498e25f8931bc9033060153404d918aa2978428fd3be4e40a09436"
    end
    on_intel do
      url "https://registry.npmjs.org/@tacticremote/server-linux-x64/-/server-linux-x64-1.18.3.tgz"
      sha256 "1e6f8634697165b1394c4bcc21943ba7b505758d19d9a2a65868459a15bd1e39"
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
