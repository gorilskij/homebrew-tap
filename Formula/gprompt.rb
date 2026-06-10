class Gprompt < Formula
  desc "A fast, configurable shell prompt with git-state detection"
  homepage "https://github.com/gorilskij/prompt"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/gorilskij/prompt/releases/download/v0.1.0/gprompt-aarch64-apple-darwin.tar.xz"
      sha256 "aee37db1075c840f22610ef77ca5074e2b00a81ca82829b26c7ff093a9c4c439"
    end
    if Hardware::CPU.intel?
      url "https://github.com/gorilskij/prompt/releases/download/v0.1.0/gprompt-x86_64-apple-darwin.tar.xz"
      sha256 "724c49fff62b89f942c85fc2dc85debc5e3d51b0ed950c07eef82d4a0041ef81"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/gorilskij/prompt/releases/download/v0.1.0/gprompt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6b0ac5d8fe8976a0057e08ce4a19e60ebb00b1ec2043b4a510dea31e77c7e794"
    end
    if Hardware::CPU.intel?
      url "https://github.com/gorilskij/prompt/releases/download/v0.1.0/gprompt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "172dd7d030f661081d3d2a1d83fd91f8b46c7ef156c0442a6e4e4195be350a39"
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
    bin.install "gprompt" if OS.mac? && Hardware::CPU.arm?
    bin.install "gprompt" if OS.mac? && Hardware::CPU.intel?
    bin.install "gprompt" if OS.linux? && Hardware::CPU.arm?
    bin.install "gprompt" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
