class SubwayCli < Formula
  desc "NYC Subway arrivals and service alerts in your terminal"
  homepage "https://github.com/ghaliomar/subway-cli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.1.0/subway-cli-aarch64-apple-darwin.tar.xz"
      sha256 "e708691f443938aa4c93bd49ac26ff4a505bc4fbf41a4b0a0e9827cbd70c2beb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.1.0/subway-cli-x86_64-apple-darwin.tar.xz"
      sha256 "0e1eb6171935228e5b768e9570fd59475ab991ecbdbb43c2734ac762da50f234"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.1.0/subway-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "bcc93ee38943af60055765179abc952bd456d3fbaa3d887deade09f243c28d9f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.1.0/subway-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "a8a8b18adbd4984d234af3a9ccffa89ffc305e63770f599a418dc9ee2233b05f"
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
