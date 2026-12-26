class Keepwake < Formula
  desc "Keep the computer awake for a set time"
  homepage "https://github.com/nixrajput/keepwake"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nixrajput/keepwake/releases/download/v0.1.0/keepwake-aarch64-apple-darwin.tar.xz"
      sha256 "465c44bde4c574df267f933af99890fca8d16042ee73782ddead9569e262e7c0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nixrajput/keepwake/releases/download/v0.1.0/keepwake-x86_64-apple-darwin.tar.xz"
      sha256 "5af6b57a01b1b1e18ff763524d14a33b7a9b498a1d7da5a5e1348423007a82c0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nixrajput/keepwake/releases/download/v0.1.0/keepwake-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "15e633eebd1d20a7e1d703fcf189a11abe001b3e1046fb464df62129eb3109e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nixrajput/keepwake/releases/download/v0.1.0/keepwake-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "23cc694e755c9be03b0344773b18906eb26104223e031507095e5e2e400bf7d0"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "keepwake", "keepwake-tray"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "keepwake", "keepwake-tray"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "keepwake", "keepwake-tray"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "keepwake", "keepwake-tray"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
