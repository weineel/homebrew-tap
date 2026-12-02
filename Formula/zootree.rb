class Zootree < Formula
  desc "A multi-repo workspace management tool with worktree and terminal multiplexer integration"
  homepage "https://github.com/weineel/zootree"
  version "0.2.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/weineel/zootree/releases/download/v0.2.5/zootree-aarch64-apple-darwin.tar.xz"
      sha256 "58a13073691341dd5dfca7c9b96c7d85904097849d3bfcf5cd480ef64d48170f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/weineel/zootree/releases/download/v0.2.5/zootree-x86_64-apple-darwin.tar.xz"
      sha256 "88ec380ebf0c95b059e8f2da1f0d5a7a7f2e8cb6d1e85b4b08b21612a07e2a91"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/weineel/zootree/releases/download/v0.2.5/zootree-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3ca7ddb34957fcf0a78afca8f7e07c1a96a87a1a3ea402521710a731acba0ddc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/weineel/zootree/releases/download/v0.2.5/zootree-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f25e4e2f02e0b7f3b3597bd6c3f9ef3e2315ffc91c7069f4fb84ca98e57c101f"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "zootree"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "zootree"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "zootree"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "zootree"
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
