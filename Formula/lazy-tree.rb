class LazyTree < Formula
  desc "Many cheap git worktrees of one project, each with its own database"
  homepage "https://github.com/WilliamThogersen/lazy-tree"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.3/lazy-tree-macos.tar.gz"
      sha256 "17fc75961c8e911b9c5b041e3a1b4b4dc39684d27f072437c48c639660e281d4"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.3/lazy-tree-macos.tar.gz"
      sha256 "17fc75961c8e911b9c5b041e3a1b4b4dc39684d27f072437c48c639660e281d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.3/lazy-tree-linux-x86_64.tar.gz"
      sha256 "f05c3c8dd5d378e0031d13c4375bed973b5ee7e51c1645b1f403cec25a032324"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.3/lazy-tree-linux-aarch64.tar.gz"
      sha256 "1ec91a2599cd96b243b598c14ac6d0b4c6bd4a86865eb3ad36d4e6982eb51654"
    end
  end

  def install
    bin.install "lazy-tree"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazy-tree --version")
    assert_match "\"os\"", shell_output("#{bin}/lazy-tree doctor --json")
  end
end
