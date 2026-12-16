class Forgedb < Formula
  desc "ForgeDB — an application database generator. Compiles a declarative .forge schema into tailored Rust database code, a TypeScript SDK, and a REST API."
  homepage "https://github.com/hoodiecollin/forgedb"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.6.1/forgedb-aarch64-apple-darwin.tar.xz"
      sha256 "5190bbcabf453350bbbca4a470e8cc65dbd0955edf322ce62cb5eb113f53ddec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.6.1/forgedb-x86_64-apple-darwin.tar.xz"
      sha256 "0479abb138ca6f1a585fc594282ef561ce54bc1ccc392454ae3085365830fcea"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.6.1/forgedb-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "862fc0fd61f21d52bb961b809a84ea693be2924998b091ad912fde66fab6f9e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hoodiecollin/forgedb/releases/download/v0.6.1/forgedb-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a6922d0fbea4e43c3b7ed40e36d90b4370a78d81c4d205af3fb972d009420320"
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
