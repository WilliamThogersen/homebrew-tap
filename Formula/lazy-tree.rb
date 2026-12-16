class LazyTree < Formula
  desc "Many cheap git worktrees of one project, each with its own database"
  homepage "https://github.com/WilliamThogersen/lazy-tree"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.5/lazy-tree-macos.tar.gz"
      sha256 "cbfc136f82db7179e2257538842587682034fe2d0e19690a741665ceb327d1d4"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.5/lazy-tree-macos.tar.gz"
      sha256 "cbfc136f82db7179e2257538842587682034fe2d0e19690a741665ceb327d1d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.5/lazy-tree-linux-x86_64.tar.gz"
      sha256 "9e24ab4c3d4ec0ceb5f7c7b9626c15ac5df5845df398c3140e74e28bd987580a"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.5/lazy-tree-linux-aarch64.tar.gz"
      sha256 "b3f871ab5033d2f7b59b8b0b0fb3bafb582be4a3f570e658cf6d608661a97f98"
    end
  end

  def install
    bin.install "lazy-tree"
  end

  service do
    run [opt_bin/"lazy-tree", "idle", "--watch", "--apply", "--prune"]
    environment_variables PATH: std_service_path_env
    keep_alive true
    log_path var/"log/lazy-tree.log"
    error_log_path var/"log/lazy-tree.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazy-tree --version")
    assert_match "\"os\"", shell_output("#{bin}/lazy-tree doctor --json")
  end
end
