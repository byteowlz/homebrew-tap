# typed: false
# frozen_string_literal: true

class Sldr < Formula
  desc "A Byteowlz tool"
  homepage "https://github.com/byteowlz/sldr"
  version "0.12.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.2/sldr-v0.12.2-x86_64-apple-darwin.tar.gz"
      sha256 "37ab99c1b62c80245f9d5ae16e99917b7ab7a569b78fd2221dee9cfff3e63a6b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.2/sldr-v0.12.2-aarch64-apple-darwin.tar.gz"
      sha256 "f4efc42d85d6d0f87f3924f0e876505f39cf87bae8df3a8512c6dcd1c82a4f4e"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.2/sldr-v0.12.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44882fceed905b3d4813682956690c6d8992f081dee6f857014df39227e19fcf"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sldr/releases/download/v0.12.2/sldr-v0.12.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9bb633e74ea0f4b8c25490e62312c88619a0e4963007794e41a477240416ca7"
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
