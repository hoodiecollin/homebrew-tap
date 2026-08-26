class Forgedb < Formula
  desc "ForgeDB — an application database generator. Compiles a declarative .forge schema into tailored Rust database code, a TypeScript SDK, and a REST API."
  homepage "https://github.com/hoodiecollin/forgedb"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.5.0/forgedb-aarch64-apple-darwin.tar.xz"
      sha256 "9d9193a4b6ce401e8b5181e287d067ee837403acc044b26352ef25896950defb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.5.0/forgedb-x86_64-apple-darwin.tar.xz"
      sha256 "da2080d776b733b29861072e9b166f8954fce125d5c0caed298376cac7fe089b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.5.0/forgedb-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1fad54712095484457027d35cab5bd2b49f5cc82f176f8d0ea8b85b2994b4d5b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.5.0/forgedb-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e14fb7ee5f9c0348c21d165973dc2263954d1d89fea52e4cd3b65b6e5f63ff73"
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
