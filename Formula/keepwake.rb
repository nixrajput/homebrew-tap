class Keepwake < Formula
  desc "Keep the computer awake for a set time"
  homepage "https://github.com/nixrajput/keepwake"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nixrajput/keepwake/releases/download/v0.1.3/keepwake-aarch64-apple-darwin.tar.xz"
      sha256 "111bfc1bf6fe397a65210a7d769b8b7548a41520cafc078d5e2c01a24801fd63"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nixrajput/keepwake/releases/download/v0.1.3/keepwake-x86_64-apple-darwin.tar.xz"
      sha256 "ce10c22eeec7b6adfddddcc4bb7e718eb1114cc06129d48378fa3d5a517f4c4c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nixrajput/keepwake/releases/download/v0.1.3/keepwake-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eb27b54926036b6186f471e011c70569878de4ba4acce0f7d5de6bf8a187b842"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nixrajput/keepwake/releases/download/v0.1.3/keepwake-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1904b4148740f29b138cbf29277356c2ae9bb98617384c3dbead47ff6e6a71bb"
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
