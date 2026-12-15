class LazyTree < Formula
  desc "Many cheap git worktrees of one DDEV project, each with its own database"
  homepage "https://github.com/WilliamThogersen/lazy-tree"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.0/lazy-tree-macos.tar.gz"
    sha256 "790ca6960b239969bafba07d68ffd08fae68ba0b0c06ce6aee0c5afe18de2302"
  end

  on_linux do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.0/lazy-tree-linux-x86_64.tar.gz"
      sha256 "fb2a1638deb0f4e85a3093bb0a95a945fe9528833a0793e6b7e2882cafc000a6"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.0/lazy-tree-linux-aarch64.tar.gz"
      sha256 "cf8434043bfc89421621cf2590f8cfc3caa21e3509bc2642b1433b0e3c4e1774"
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
