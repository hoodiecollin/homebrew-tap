class Forgedb < Formula
  desc "ForgeDB — an application database generator. Compiles a declarative .forge schema into tailored Rust database code, a TypeScript SDK, and a REST API."
  homepage "https://github.com/hoodiecollin/forgedb"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.6.0/forgedb-aarch64-apple-darwin.tar.xz"
      sha256 "8b46cca5ee88e2e54e4487bab84543ea4fec16e4e84c27220b3cd426bd0517f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.6.0/forgedb-x86_64-apple-darwin.tar.xz"
      sha256 "a90692186bd72c3fdc1f3e282bef94aa35673fa948c33bd8d371cb0e11dc4290"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.6.0/forgedb-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7abc1132cb7fd2a753fdef224f725145fc02e41931861ae8a115f96d9f98db97"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.6.0/forgedb-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d204727e86b71db8fe05982a27eecf17dc8b8c5ca9202a82f18abfbbacbad246"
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
