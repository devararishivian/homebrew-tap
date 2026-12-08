class Annorex < Formula
  desc "Annotate coding-agent replies and changed files in a Rex pane, then send the notes back. Antigravity CLI, Claude Code, Codex CLI, OpenCode, Pi, OhMyPi."
  homepage "https://github.com/devararishivian/annorex"
  version "0.8.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/devararishivian/annorex/releases/download/v0.8.1/annorex-aarch64-apple-darwin.tar.xz"
      sha256 "91261ce55a66b4ca3b1056a21a023d818bf9f104ed9674bec2d6d3f3943bd5ce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/devararishivian/annorex/releases/download/v0.8.1/annorex-x86_64-apple-darwin.tar.xz"
      sha256 "5108f80f7956a088abfc4deb0bf4e18c2d7444548c7e0ecceb4cc1d8a53024f5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin":  {},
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
      bin.install "annorex"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "annorex"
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
