class Gprompt < Formula
  desc "A fast, configurable shell prompt with git-state detection"
  homepage "https://github.com/gorilskij/prompt"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/gorilskij/prompt/releases/download/v0.1.1/gprompt-aarch64-apple-darwin.tar.xz"
      sha256 "e5c79fb3149a9645bf1b752dd1a33f53c40cc06c2938c173a0f4732412c30597"
    end
    if Hardware::CPU.intel?
      url "https://github.com/gorilskij/prompt/releases/download/v0.1.1/gprompt-x86_64-apple-darwin.tar.xz"
      sha256 "6a19d58ce2492350130e98ece6929c79f14090cc65429906be4882b0a7bb0279"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/gorilskij/prompt/releases/download/v0.1.1/gprompt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9f5ee217e9dcbecefc958642936552f9e12b84ef5ce17a0dca6a464699f71d7b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/gorilskij/prompt/releases/download/v0.1.1/gprompt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "867aa9a83b177de013330738d9f95217cf3077a92d61dee7900c3338842c3c08"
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
