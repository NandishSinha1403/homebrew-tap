class DeltaLang < Formula
  desc "deltac: run Delta programs, draw machines, and a REPL"
  homepage "https://delta.nandish.dev"
  version "2.0.0-rc.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/NandishSinha1403/delta/releases/download/v2.0.0-rc.1/delta-cli-aarch64-apple-darwin.tar.xz"
      sha256 "51f13dd8a436ea97295f5f26274c5b263eb060acad69296749341335c99bd64f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/NandishSinha1403/delta/releases/download/v2.0.0-rc.1/delta-cli-x86_64-apple-darwin.tar.xz"
      sha256 "fab2bf7ac4fa9198e8bb2f92be88a9fde49d31d6677f34aa7b3d4a5eec23960a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/NandishSinha1403/delta/releases/download/v2.0.0-rc.1/delta-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "ecabd05b2ed102e7bfef5450a8eed8e214e0fdc826419c704d2a73f837af95c2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/NandishSinha1403/delta/releases/download/v2.0.0-rc.1/delta-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "379c64556002a367c8d0cc4e299ce20ce72408ff420df9e8d461ed456636f879"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "deltac"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "deltac"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "deltac"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "deltac"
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
