cask "lazy-disk" do
  version "0.1.0"
  sha256 "62bb666fcabb65bc76e3c251c41fb65de14d411943e4c1bc2b25bb7743c1d2db"

  url "https://github.com/WilliamThogersen/lazy-disk/releases/download/v#{version}/LazyDisk-#{version}-arm64.tar.gz"
  name "Lazy Disk"
  desc "Fast native disk space analyzer with an interactive sunburst"
  homepage "https://github.com/WilliamThogersen/lazy-disk"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Lazy Disk.app"
  binary "#{appdir}/Lazy Disk.app/Contents/MacOS/lazy-disk"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Lazy Disk.app"],
                   must_succeed: false
  end

  uninstall quit: "app.lazydisk"

  zap trash: [
    "~/Library/Caches/app.lazydisk",
    "~/Library/Saved Application State/app.lazydisk.savedState",
  ]

  caveats <<~EOS
    Lazy Disk is signed ad hoc, not notarized. The install removes the quarantine flag so it opens.
    If macOS still blocks it, run:
      xattr -dr com.apple.quarantine "/Applications/Lazy Disk.app"
    To measure protected folders, give Lazy Disk Full Disk Access (Settings, cmd-,).
  EOS
end
