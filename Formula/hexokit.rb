class Hexokit < Formula
  desc "Tmux session manager with web UI"
  homepage "https://github.com/sahil87/hexokit"
  version "3.44.0"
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
      sha256 "a93a76698b0aed282f1f8851c60d182aef68aeef577aecf794889bad0f12b936"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-darwin-amd64.tar.gz"
      sha256 "aabf49715b9f3cf6d7eff5989f29a184a7bdc4aff61bb3cca1841e3a23ba69ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-arm64.tar.gz"
      sha256 "df3184bd6055b16c552c69d02fe825e71a864f1065170c7ed536019e9b521f45"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-amd64.tar.gz"
      sha256 "ace0073d9ca01c6e5dd3905b031e30cfcc06265f0f22fe2ab4fdc68e76c4d338"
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
