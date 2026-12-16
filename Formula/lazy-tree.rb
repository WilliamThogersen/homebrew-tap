class LazyTree < Formula
  desc "Many cheap git worktrees of one project, each with its own database"
  homepage "https://github.com/WilliamThogersen/lazy-tree"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.4/lazy-tree-macos.tar.gz"
      sha256 "7e985ef50bfdb3b66fd2bd507aad8d818a0ed4201bd6fcd402af54f02f51ff77"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.4/lazy-tree-macos.tar.gz"
      sha256 "7e985ef50bfdb3b66fd2bd507aad8d818a0ed4201bd6fcd402af54f02f51ff77"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.4/lazy-tree-linux-x86_64.tar.gz"
      sha256 "df1e738820b84196f19dd61caeea09f2ecf1dae8ad0af9b0aa65753514a8bbcf"
    end
    on_arm do
      url "https://github.com/WilliamThogersen/lazy-tree/releases/download/v0.1.4/lazy-tree-linux-aarch64.tar.gz"
      sha256 "538582e50e7df804a08c5ff526d9a15d3cd6133c4bbcd52802cd5a0793f6e3a1"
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
