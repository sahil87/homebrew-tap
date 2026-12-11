class Shll < Formula
  desc "Meta-CLI for the HexoKit toolkit — update, shell-init, and version across all shll tools"
  homepage "https://github.com/sahil87/shll"
  version "0.3.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-darwin-arm64.tar.gz"
      sha256 "1150bece3498111ad9d8458e88a8544ef5b7278fe0fdfa9e03fc1d5c53710f51"
    end
    on_intel do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-darwin-amd64.tar.gz"
      sha256 "1c752e5bbc9a05a3906089da2cfd3922ec5fea1c1f7935d5bedeb3a66dd947ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-linux-arm64.tar.gz"
      sha256 "a2a7dca0909ef2834527d2f2becb618fff7c5a0536dc787619e77d4a9e747af2"
    end
    on_intel do
      url "https://github.com/sahil87/shll/releases/download/v#{version}/shll-linux-amd64.tar.gz"
      sha256 "bd6928d92ad457a4614c7969a47e32988987d959870c1fb2bfe6db0647e6a9a0"
    end
  end

  def install
    bin.install "shll"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shll --version")
  end
end
