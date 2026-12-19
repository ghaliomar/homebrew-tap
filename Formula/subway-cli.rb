class SubwayCli < Formula
  desc "NYC Subway arrivals and service alerts in your terminal"
  homepage "https://github.com/ghaliomar/subway-cli"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.2.0/subway-cli-aarch64-apple-darwin.tar.xz"
      sha256 "b55b975cf7a1c80b9409a266d4383ccfc4d4e739a3dc25541a9d77a66fc3b557"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.2.0/subway-cli-x86_64-apple-darwin.tar.xz"
      sha256 "20686c345094c953d223c9db31e5457356465f7572a16d0a16afd4484cbb10af"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.2.0/subway-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "0702f0ab63dd147dd1b3b0ce1051d9e0b5e99dde96f1d97b18fdabae7485bfd6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ghaliomar/subway-cli/releases/download/v0.2.0/subway-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "c249cb546010c1b5f8079cf51bdd8248c86b51c7f05fa17abfff4fe53de10131"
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
