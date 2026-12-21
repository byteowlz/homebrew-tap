# typed: false
# frozen_string_literal: true

class Sldr < Formula
  desc "A Byteowlz tool"
  homepage "https://github.com/byteowlz/sldr"
  version "0.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.0/sldr-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "e99bed53db4279e4bfac9615e19e05dd22d6d62369e6e2c99d02521fee94baa6"
    end
    if Hardware::CPU.arm?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.0/sldr-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "220ffe03d1d11bf415a0cbb0218d4b83b7880f9ca287e8a5c31ca6440b7b3d6e"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.0/sldr-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a838c263822c5f6853f9abef103080775c12b653b8e9ec858fba8f4bd7d79f23"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.0/sldr-v0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7009a66c66841d008337c86e4f8724b4e91250fc30b6563c7f1244f24f16847"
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
    system "#{bin}/sldr", "--version"
  end
end
