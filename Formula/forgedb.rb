class Forgedb < Formula
  desc "ForgeDB — an application database generator. Compiles a declarative .forge schema into tailored Rust database code, a TypeScript SDK, and a REST API."
  homepage "https://github.com/hoodiecollin/forgedb"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.4.1/forgedb-aarch64-apple-darwin.tar.xz"
      sha256 "1463072a9f9fb313f4449cb615ed311c6890b54d060e8d82431bc7989ba4f8c0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.4.1/forgedb-x86_64-apple-darwin.tar.xz"
      sha256 "bebcefdacd05365ec45fb00784e937091750259d1b9389c8da979b265a8970fb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.4.1/forgedb-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cbe0c65ef3bf4716c9e6e3a29b16317fac334b2241055970fa4896e8d4a7ef9f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.4.1/forgedb-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b4bb91761e7e3b7110f6137bda3ae76bed610dbf9850d60856163eed9e034c44"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "forgedb", "forgedb-lsp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "forgedb", "forgedb-lsp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "forgedb", "forgedb-lsp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "forgedb", "forgedb-lsp"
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
