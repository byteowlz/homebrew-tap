# typed: false
# frozen_string_literal: true

class Scrpr < Formula
  desc "Get main text from websites in the cli"
  homepage "https://github.com/byteowlz/scrpr"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/byteowlz/scrpr/releases/download/v1.5.0/scrpr-v1.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "be53fafe33ff4cfa8c392fb5064b7388c7d685881eed3494a84d5c5298d4a3a8"
    end
    if Hardware::CPU.arm?
      url "https://github.com/byteowlz/scrpr/releases/download/v1.5.0/scrpr-v1.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "d0c92c17a62807487e743f71a1f40f03a8939bcb230307bf32daae0e72c1b89e"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/scrpr/releases/download/v1.5.0/scrpr-v1.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a5bf2892cc57650442a4bb4c597831c976f63d868498d345709c5d47ad281c1"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/byteowlz/scrpr/releases/download/v1.5.0/scrpr-v1.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9055dfe38fd7775cdc53a3ff2f52b4a6ccf92a7ee58b48e7a56f5079cd76693a"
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
    system "#{bin}/scrpr", "--version"
  end
end
