class Hexokit < Formula
  desc "Tmux session manager with web UI"
  homepage "https://github.com/sahil87/hexokit"
  version "3.43.0"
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
      sha256 "9e624fc0fa14241981357ccc0e65d0bd9b96fb870e9bef55ba0a953ae5cd4d84"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-darwin-amd64.tar.gz"
      sha256 "2b1ba66fffaa22c6d95083a908b29180a765df00253f33ec4772a973c74415f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-arm64.tar.gz"
      sha256 "a9a44d832705d4bd6959e501acc5267f552638d6e438db6ca32633e3338af392"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-amd64.tar.gz"
      sha256 "42ce8b87bda843638be017a246eb8f0bd70359b6d73431ed8872561e0b942271"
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
