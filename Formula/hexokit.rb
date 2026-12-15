class Hexokit < Formula
  desc "Tmux session manager with web UI"
  homepage "https://github.com/sahil87/hexokit"
  version "3.42.0"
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
      sha256 "2698f55e0b086275a6d34c2ed4de1241ce3242440ec5fb77039fcdba4b091d50"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-darwin-amd64.tar.gz"
      sha256 "7b3a5761c99deec6914f4a90147823bb8f5c3ea029ac82c160ba825ab31c7b03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-arm64.tar.gz"
      sha256 "6a994d1a640aa55d0b053007fc05798c541be15806bc2b74bb84cf06017cd934"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-amd64.tar.gz"
      sha256 "89bf65baa112e93bde06c22b40e716d73d8c2b6c76afb5498a3ed7117a9500e1"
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
