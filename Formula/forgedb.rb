class Forgedb < Formula
  desc "ForgeDB — an application database generator. Compiles a declarative .forge schema into tailored Rust database code, a TypeScript SDK, and a REST API."
  homepage "https://github.com/hoodiecollin/forgedb"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.4.0/forgedb-aarch64-apple-darwin.tar.xz"
      sha256 "8ea84675dc747d68bbaedd4d92c2c6293fd5a1a1e2917c16d29dc36bd387b37c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.4.0/forgedb-x86_64-apple-darwin.tar.xz"
      sha256 "4e08646001505c841dd04e13915af2c78536445b514ff951565615a554e5b729"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.4.0/forgedb-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "59669d295eeb5070814547a28024a119f0a5668537bc7a47314f1bd957958ec4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.4.0/forgedb-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "563b37eff18ec1b973200d1de90f5bfb01ad1efb1ddd587e7eb350c48de1bee7"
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
