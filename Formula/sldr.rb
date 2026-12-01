# typed: false
# frozen_string_literal: true

class Sldr < Formula
  desc "A Byteowlz tool"
  homepage "https://github.com/byteowlz/sldr"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/byteowlz/sldr/releases/download/v0.11.0/sldr-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "6dac8c4d90ffc3378619a779118888b10345c095e6670f6ec780c7832391b8a2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/byteowlz/sldr/releases/download/v0.11.0/sldr-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "b5f90e2d68f4e2ab9ed12ffa6209994d93aa387e441d720389769c68e795b216"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sldr/releases/download/v0.11.0/sldr-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "523460645f706d87c5c791aa0a7a64205b2020d9b27d9da5353f45585c949d8d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sldr/releases/download/v0.11.0/sldr-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "12c4bc9ffc55a4982a4bdcea3e83dbd1a55b4bf2e61136e12084a8377772687b"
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
