# typed: false
# frozen_string_literal: true

class Skdlr < Formula
  desc "Cross-platform task scheduler with native OS integration"
  homepage "https://github.com/byteowlz/skdlr"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/byteowlz/skdlr/releases/download/v0.4.0/skdlr-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "2ffab0201ba48057455f5579c1c4c4d4c12d01c4afcccca1b6d4571834a36864"
    end
    if Hardware::CPU.arm?
      url "https://github.com/byteowlz/skdlr/releases/download/v0.4.0/skdlr-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "fe79f3e4a9f4505a4089ac7548c452ac103bcdb5b4bcd0272122762ad62978cb"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/skdlr/releases/download/v0.4.0/skdlr-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f6af3d0aedfb0a56be29b190bed57fe69567f897a46a069a8f6ff0e595a32f3"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/skdlr/releases/download/v0.4.0/skdlr-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "687d4996b8e7144f7dff00e867931198381f85275a0fc40b4b60d60ac6bdf167"
    end
  end

  def install
    # byt-packaged tarballs stage executables under bin/; older flat
    # tarballs keep them at the archive root. Support both.
    if Dir.exist?("bin")
      bin.install Dir["bin/*"]
    else
      Dir.glob("*").each do |file|
        next if File.directory?(file)
        next unless File.executable?(file)
        bin.install file
      end
    end
  end

  test do
    system "#{bin}/skdlr", "--version"
  end
end
