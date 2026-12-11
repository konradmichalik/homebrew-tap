class Relay < Formula
  desc "Command line interface for relay, the .http client"
  homepage "https://github.com/konradmichalik/relay"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/konradmichalik/relay/releases/download/cli/v0.1.0/relay-cli-aarch64-apple-darwin.tar.xz"
      sha256 "68b4b2d98dc0e5400a52b0fe8ce6e25fbeda460580e7065a0988e9004199614b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/konradmichalik/relay/releases/download/cli/v0.1.0/relay-cli-x86_64-apple-darwin.tar.xz"
      sha256 "6cf5557a83048411f3e04263044487721021a9b778e8c4aee605325575206069"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/konradmichalik/relay/releases/download/cli/v0.1.0/relay-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b9338b4ac1719af89cc1c40bfba332f90725bb1c2dd7f4c3d4d855ed2a3eae6e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/konradmichalik/relay/releases/download/cli/v0.1.0/relay-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fc0f2345e1233be808845f8afb8c1585865c1a7d2dc882456ae7a9e401a861a5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "relay"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "relay"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "relay"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "relay"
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
