class Hexokit < Formula
  desc "Tmux session manager with web UI"
  homepage "https://github.com/sahil87/hexokit"
  version "3.40.1"
  license "MIT"

  # tmux is a hard runtime dependency — every HexoKit feature drives a tmux
  # server. Declaring it pulls a current tmux onto hosts that lack one and
  # keeps brew-managed tmux current via `brew upgrade`. It cannot upgrade a
  # stale already-installed keg (Homebrew deps carry no version floor) —
  # HexoKit's daemon-start version check owns that (change 260819-vtd1).
  depends_on "tmux"

  # code-server backs the `code` lens (change 260811-k3vp) — the dashboard
  # embeds it via /proxy on the deterministic RK_PORT+2 port and treats it
  # as always installed. HexoKit manages the install itself (a digest-verified
  # standalone tarball under $XDG_STATE_HOME/hexokit/code-server/bin, acquired on
  # first daemon start or via `xk code-server install`), so there is deliberately NO
  # depends_on — Homebrew's code-server formula is deprecated/pinned and
  # would make this formula uninstallable when disabled.

  on_macos do
    on_arm do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-darwin-arm64.tar.gz"
      sha256 "6fd375cf6ecfc4da9e7781dffbb0d8c8a3d7635bebe04fd59b390ffb55148911"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-darwin-amd64.tar.gz"
      sha256 "d6794ab92289d7762bfe2e71ffcdb1d844abf12df8c8b785df3870887c62449d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-arm64.tar.gz"
      sha256 "c2214dd9eab433ef686703d2ef3a2ea2ca72573fe88ac641e472b0ecac61efe9"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-amd64.tar.gz"
      sha256 "1d8a6dc217d140e3588d33d33431d9545869235a6a9ce69037359cf440d7fba0"
    end
  end

  def install
    bin.install "hexokit"
    bin.install_symlink bin/"hexokit" => "xk"
    bin.install_symlink bin/"hexokit" => "rk"
    bin.install_symlink bin/"hexokit" => "run-kit"
  end

  test do
    assert_match "hexokit version", shell_output("#{bin}/hexokit --version")
    assert_match "hexokit version", shell_output("#{bin}/xk --version")
    assert_match "hexokit version", shell_output("#{bin}/rk --version")
    assert_match "hexokit version", shell_output("#{bin}/run-kit --version")
  end
end
