class Hexokit < Formula
  desc "Tmux session manager with web UI"
  homepage "https://github.com/sahil87/hexokit"
  version "3.40.3"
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
      sha256 "5cc33db5f8e1dfa5cb7e627c498f2549273a83d38fe7ee82df79e7980aee7afe"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-darwin-amd64.tar.gz"
      sha256 "81a4eb0673f4c010042e6fed4d343b1f6a1e00d43d56960ec670a52e131a2e9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-arm64.tar.gz"
      sha256 "8e178d1127db381624d44df382439ca03331d11893ab650c7b987cda08099557"
    end
    on_intel do
      url "https://github.com/sahil87/hexokit/releases/download/v#{version}/hexokit-linux-amd64.tar.gz"
      sha256 "7df2eacf5ea7648531136cdf48efcd44c08e6a04b47feae1d2998a31f84d81e3"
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
