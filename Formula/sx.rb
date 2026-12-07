# typed: false
# frozen_string_literal: true

class Sx < Formula
  desc "use searxng from the command line"
  homepage "https://github.com/byteowlz/sx"
  version "2.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/byteowlz/sx/releases/download/v2.6.0/sx-v2.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "3dbbdedd4e8489b73739ee2803a6a11a2c434f7bc221b3d3683076ae7c658047"
    end
    if Hardware::CPU.arm?
      url "https://github.com/byteowlz/sx/releases/download/v2.6.0/sx-v2.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "07427e6ff27e14e1ef489e636015b7015a7518704e5c30e5f2c25712676c79ee"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sx/releases/download/v2.6.0/sx-v2.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7d879425cd09646f084c58e5a34c129477ffd56bce97aa1108ce733929a39e5"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/sx/releases/download/v2.6.0/sx-v2.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c334d50bbbedfc729490f456b14e2a7b7ad01cd3e69e1765958dc29790c2964"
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
    system "#{bin}/sx", "--version"
  end
end
