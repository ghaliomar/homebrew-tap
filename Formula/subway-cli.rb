class SubwayCli < Formula
  desc "NYC Subway arrivals and service alerts in your terminal"
  homepage "https://github.com/ghaliomar/subway-cli"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.3.0/subway-cli-aarch64-apple-darwin.tar.xz"
      sha256 "ad0ad3f55c6da55e420362ed0a2864135036b7f55b8fb197f4512de4ff8a0b72"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.3.0/subway-cli-x86_64-apple-darwin.tar.xz"
      sha256 "39b9634e0793478a853ecf610b1ad9afd8f60be73452a592531be5ff137e3383"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.3.0/subway-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7908c883ba26b9cf5ad3437e70b362871a75f5fe363f4b31a9a4e70fd4d23768"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.3.0/subway-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b88cd4bb676d317512ecd83f6b2c89c29fb7c71bb9752ae3601cb286e043bfb2"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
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
      bin.install "subway"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "subway"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "subway"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "subway"
    end

    install_binary_aliases!

    # Added by subway-cli's release workflow (.github/patch-formula.rb):
    generate_completions_from_executable(bin/"subway", "completions")
    man1.install "subway.1"

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
