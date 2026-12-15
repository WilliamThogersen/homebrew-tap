class LazyTree < Formula
  desc "Many cheap git worktrees of one project, each with its own database"
  homepage "https://github.com/WilliamThogersen/lazy-tree"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.2/lazy-tree-macos.tar.gz"
      sha256 "9b484edfb09261beecc7da0d71c00248e5101d53f0885744c1102fe24d924471"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.2/lazy-tree-macos.tar.gz"
      sha256 "9b484edfb09261beecc7da0d71c00248e5101d53f0885744c1102fe24d924471"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.2/lazy-tree-linux-x86_64.tar.gz"
      sha256 "5dcce2cd4313dce83f02b7d504b2ce3d2046731a740e907644b3f963ad120a61"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.2/lazy-tree-linux-aarch64.tar.gz"
      sha256 "00e1db93bdfcbbd726a9711a5b87f016d3237f41219ef83adba78a808da6cd72"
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
